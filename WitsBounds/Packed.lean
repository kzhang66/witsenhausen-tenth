module

public meta import Lean.Elab.Command
public meta import Lean.Elab.Term

public meta section

/-! Author: Kaiqing Zhang. AI-assisted.
Compact storage of the numeric certificates. `unpack_data "..."` decodes a text into a list of natural numbers and
`packed% i` is the `i`-th number of that list as an ordinary numeral, exactly as if it were written out in the file.
Nothing here is trusted: the kernel sees only the numerals and checks every theorem about them.

The text holds 13 bits in two printable characters. The bits are those of an adaptive binary range coder. -/
namespace WitsPacked
open Lean Elab

initialize numbers : EnvExtension (Array Nat) ← registerEnvExtension (pure #[])

structure St where
  data : ByteArray
  pos : Nat := 0
  acc : Nat := 0
  bits : Nat := 0
  range : Nat := 4294967295
  code : Nat := 0
  prob : Array Nat

abbrev M := StateM St

def value (c : UInt8) : Nat :=
  let n := c.toNat - 32
  if n < 2 then n else if n < 60 then n - 1 else n - 2

/-- The next byte of the coder; zeros after the end. -/
def St.byte (s : St) : Nat × St :=
  if s.bits < 8 then
    if s.pos + 1 < s.data.size then
      let v := value (s.data.get! s.pos) * 93 + value (s.data.get! (s.pos+1))
      let acc := s.acc * 8192 + v
      let bits := s.bits + 5
      (acc >>> bits, { s with pos := s.pos + 2, acc := acc % (1 <<< bits), bits := bits })
    else (s.acc <<< (8 - s.bits), { s with acc := 0, bits := 0 })
  else
    let bits := s.bits - 8
    (s.acc >>> bits, { s with acc := s.acc % (1 <<< bits), bits := bits })

partial def St.norm (s : St) : St :=
  if s.range < 16777216 then
    let (b, s) := s.byte
    { s with range := s.range * 256, code := s.code * 256 + b }.norm
  else s

/-- One adaptive bit. An entry is `4 * probability of 0 + number of uses (at most 3)`. -/
def bit (ctx : Nat) : M Nat := modifyGet fun s =>
  let e := s.prob[ctx]!
  let p := e / 4
  let n := e % 4
  let r := n + 2
  let n := if n < 3 then n + 1 else 3
  let bound := (s.range / 4096) * p
  if s.code < bound then
    let p := min 4064 (p + ((4096 - p) >>> r))
    (0, { s with range := bound, prob := s.prob.set! ctx (4 * p + n) }.norm)
  else
    let p := max 32 (p - (p >>> r))
    (1, { s with range := s.range - bound, code := s.code - bound, prob := s.prob.set! ctx (4 * p + n) }.norm)

partial def direct (n : Nat) (v : Nat := 0) : M Nat := do
  if n == 0 then return v
  let k := min n 8
  let b ← modifyGet fun s =>
    let r := s.range >>> k
    let b := s.code / r
    (b, { s with range := r, code := s.code - b * r }.norm)
  direct (n - k) (v <<< k + b)

def treeLoop (base : Nat) : Nat → Nat → M Nat
  | 0, k => return k
  | n+1, k => do treeLoop base n (2 * k + (← bit (base + k)))

def tree (base n : Nat) : M Nat := return (← treeLoop base n 1) - 1 <<< n

/-- A natural number: length, three modelled bits, the rest direct. Uses 4096 contexts. -/
def nat (base : Nat) : M Nat := do
  let n ← tree base 8
  let t := min n 3
  let k ← treeLoop (base + 256 + 8 * n) t 1
  let r ← direct (n - t) k
  return r - 1

def int (base : Nat) : M Int := do
  let a ← nat base
  return if a % 2 == 0 then ((a / 2 : Nat) : Int) else - (((a + 1) / 2 : Nat) : Int)

/-- Positions and lengths of the fields of a leaf, by tag. -/
def fields : Nat → Array (Nat × Nat)
  | 2 => #[]
  | 3 => #[(3,10)]
  | 4 => #[(3,10),(13,10),(23,9),(32,32),(64,32)]
  | 5 => #[(3,10),(13,13),(26,13),(39,13)]
  | _ => #[(3,10),(13,10),(23,9),(32,32),(64,32),(96,13),(109,13),(122,13),(135,13),(148,13)]

def width : Nat → Nat
  | 2 => 3 | 3 => 13 | 4 => 96 | 5 => 52 | _ => 161

structure Tab where
  modes : Array Nat
  last : Array Nat

def leaf (tag : Nat) (t : Tab) : M (Nat × Tab) := do
  let mut last := t.last
  let mut c := tag
  let mut cur := 0
  let mut old := 0
  let mut q := 0
  for (a, b) in fields tag do
    let id := tag * 10 + q
    let base := 8192 + 12288 * id
    let before := last[id]!
    let v ← match t.modes[id]! with
      | 0 => do
        let h ← tree (base + 4096) (min b 13)
        direct (b - 13) h
      | 1 => pure ((before : Int) + (← int base)).toNat
      | 2 => pure ((cur : Int) + (← int base)).toNat
      | _ => pure ((before : Int) + cur - old + (← int base)).toNat
    last := last.set! id v
    old := before
    cur := v
    c := c + v <<< a
    q := q + 1
  return (c, { t with last })

/-- A tree of tiles in prefix order; returns the code and its length in bits. -/
partial def tile (parent depth : Nat) (t : Tab) : M (Nat × Nat × Tab) := do
  let tag ← tree (1024 + 8 * (12 * parent + min depth 11)) 3
  if tag < 2 then
    let n ← tree (4096 + 512 * tag) 9
    let (l, w, t) ← tile tag (depth + 1) t
    let (r, u, t) ← tile tag (depth + 1) t
    return (tag + n <<< 3 + w <<< 12 + l <<< 32 + r <<< (32 + w), 32 + w + u, t)
  else
    let (c, t) ← leaf tag t
    return (c, width tag, t)

def tiles : M (Array Nat) := do
  let mut modes := #[]
  for _ in [0:80] do modes := modes.push (← direct 2)
  let mut t : Tab := { modes, last := Array.replicate 80 0 }
  let count ← direct 16
  let mut out := #[]
  for _ in [0:count] do
    let n ← direct 16
    let mut z := 0
    let mut at_ := 0
    for _ in [0:n] do
      let (c, w, t') ← tile 2 0 t
      t := t'
      z := z + (w + c <<< 20) <<< at_
      at_ := at_ + 20 + w
    out := out.push z
  return out

/-- Numbers made of rows of words, each column predicted by finite differences. -/
def rows : M (Array Nat) := do
  let kinds ← direct 8
  let cols ← direct 8
  let mut widths := #[]
  for _ in [0:cols] do widths := widths.push (← direct 16)
  let count ← direct 16
  let mut out := #[]
  for i in [0:count] do
    let n ← direct 16
    let mut orders := #[]
    for _ in [0:cols] do orders := orders.push (← direct 2)
    let mut hist : Array (Int × Int × Int) := Array.replicate cols (0, 0, 0)
    let mut parts : Array Nat := #[]
    let mut z := 0
    let mut at_ := 0
    for j in [0:n] do
      let c := j % cols
      let (x, y, u) := hist[c]!
      let guess := match orders[c]! with
        | 0 => 0 | 1 => x | 2 => 2 * x - y | _ => 3 * x - 3 * y + u
      let v := guess + (← int (4096 * ((i % kinds) * cols + c)))
      hist := hist.set! c (v, x, y)
      z := z + v.toNat <<< at_
      at_ := at_ + widths[c]!
      if at_ > 8192 && c + 1 == cols then
        parts := parts.push z
        z := 0
        at_ := 0
    let step := if parts.size == 0 then 0 else
      let w := widths.foldl (· + ·) 0
      (8192 / w + 1) * w
    z := parts.foldr (fun p r => p + r <<< step) z
    out := out.push z
  return out

def decode (text : String) : Array Nat :=
  let data := text.toUTF8
  let s : St := { data, prob := Array.replicate 1048576 8192 }
  let start : M (Array Nat) := do
    modify fun s => Id.run do
      let mut s := s
      for _ in [0:4] do
        let (b, s') := s.byte
        s := { s' with code := s'.code * 256 + b }
      return s
    if (← direct 8) == 0 then tiles else rows
  (start.run s).1

syntax (name := unpackData) "unpack_data " str : command

@[command_elab unpackData] def elabUnpack : Command.CommandElab := fun stx => do
  let some s := stx[1].isStrLit? | throwUnsupportedSyntax
  let a := decode s
  modifyEnv fun e => numbers.setState e a

syntax (name := packedNat) "packed% " num : term

@[term_elab packedNat] def elabPacked : Term.TermElab := fun stx _ => do
  let some i := stx[1].isNatLit? | throwUnsupportedSyntax
  let a := numbers.getState (← getEnv)
  if h : i < a.size then return mkNatLit a[i] else throwError "no packed number {i}"

end WitsPacked
