module
public import Lean.Elab.Command
public meta import Lean.Elab.Command
public import Mathlib.Data.Nat.Notation
@[expose] public section
/-! AI-assisted. `#raw f` writes, for the function `f` and every project function it uses, a copy `f.raw`
whose natural-number operations are the constants the kernel evaluates directly. Each copy comes with a
theorem `f.raw_eq : f.raw = f`, proved by `rfl` and checked by the kernel. -/
namespace WitsBounds.RawOps
open Lean Meta Elab Command
meta def bin : List (Name × Name) :=
  [(``HAdd.hAdd,``Nat.add),(``HSub.hSub,``Nat.sub),(``HMul.hMul,``Nat.mul),(``HDiv.hDiv,``Nat.div),(``HMod.hMod,``Nat.mod),
   (``HPow.hPow,``Nat.pow),(``HShiftRight.hShiftRight,``Nat.shiftRight),(``HShiftLeft.hShiftLeft,``Nat.shiftLeft),
   (``HAnd.hAnd,``Nat.land),(``HOr.hOr,``Nat.lor),(``HXor.hXor,``Nat.xor)]
meta def isNat (e : Expr) : Bool := e.isConstOf ``Nat
meta partial def tr (own : NameMap Name) (e : Expr) : MetaM Expr := do
  Meta.transform e (pre := fun e => do
    let f := e.getAppFn; let a := e.getAppArgs
    if let .const n _ := f then
      if n == ``OfNat.ofNat && a.size == 3 && isNat a[0]! then
        if let some k := a[1]!.rawNatLit? then return .done (mkRawNatLit k)
      if let some r := bin.lookup n then
        if a.size == 6 && isNat a[0]! && isNat a[1]! && isNat a[2]! then return .visit (mkApp2 (mkConst r) a[4]! a[5]!)
      if n == ``Min.min && a.size == 4 && isNat a[0]! then return .visit (mkApp2 (mkConst ``Nat.min) a[2]! a[3]!)
      if n == ``Max.max && a.size == 4 && isNat a[0]! then return .visit (mkApp2 (mkConst ``Nat.max) a[2]! a[3]!)
      if n == ``BEq.beq && a.size == 4 && isNat a[0]! then
        let r := mkApp2 (mkConst ``Nat.beq) a[2]! a[3]!
        if ← withDefault <| isDefEq e r then return .visit r
      if let some m := own.find? n then return .visit (mkAppN (mkConst m f.constLevels!) a)
      if let some i ← getMatcherInfo? n then
        if a.size ≥ i.arity then
          if let some v := (← getConstInfo n).value? then
            return .visit ((v.instantiateLevelParams (← getConstInfo n).levelParams f.constLevels!).beta a)
    return .continue)
meta partial def order (roots : List Name) (stop : Name → Bool) : MetaM (Array Name) := do
  let mut seen : NameSet := {}; let mut out := #[]; let mut st := roots.map (·,false)
  while !st.isEmpty do
    let (n,b) := st.head!; st := st.tail!
    if b then out := out.push n; continue
    if seen.contains n then continue
    seen := seen.insert n
    if (← getEnv).contains (n.str "raw") then out := out.push n; continue
    let some (.defnInfo d) := (← getEnv).find? n | continue
    if d.value.isRawNatLit || (d.value.isAppOfArity ``OfNat.ofNat 3) || stop n || (← isMatcher n) then continue
    if ← isProp d.type then continue
    st := (d.value.getUsedConstants.toList.filter fun x => (`ContactsV3).isPrefixOf x || (`Four).isPrefixOf x).map (·,false) ++ (n,true)::st
  return out
elab "#raw " fs:ident+ " stop " ss:ident* : command => liftTermElabM do
  let stops ← ss.toList.mapM fun s => realizeGlobalConstNoOverload s.raw
  let os ← order (← fs.toList.mapM fun f => realizeGlobalConstNoOverload f.raw) (stops.contains ·)
  let mut own : NameMap Name := {}
  for n in os do
    let some (.defnInfo d) := (← getEnv).find? n | continue
    let m := n.str "raw"
    if (← getEnv).contains m then own := own.insert n m; continue
    let v ← instantiateMVars (← tr own d.value)
    addDecl (forceExpose := true) (.defnDecl {name := m, type := d.type, value := v, levelParams := d.levelParams, hints := d.hints, safety := .safe})
    let l := d.levelParams.map mkLevelParam
    -- the copies used inside, one after another: first the plain operations (by rfl), then f = f.raw for each of them
    let used := (d.value.getUsedConstants.filter own.contains)
    let v0 ← instantiateMVars (← tr {} d.value)
    let mut cur := v0
    let mut pf ← mkExpectedTypeHint (← mkEqRefl (mkConst n l)) (← mkEq v0 (mkConst n l))
    let mut simple := true
    for c in used do if !((← getConstInfo c).levelParams.isEmpty) then simple := false
    if simple then
      for c in used do
        let r := (own.find? c).get!
        let lam ← withLocalDeclD `x (← getConstInfo c).type fun x => do
          mkLambdaFVars #[x] (cur.replace fun e => if e.isConstOf c then some x else none)
        let nxt := lam.beta #[mkConst r]
        let e ← mkCongrArg lam (mkConst (c.str "raw_eq"))
        pf ← mkEqTrans (← mkExpectedTypeHint e (← mkEq nxt cur)) pf
        cur := nxt
    else pf ← mkEqRefl (mkConst n l)
    let t ← mkEq (mkConst m l) (mkConst n l)
    addDecl (forceExpose := true) (.thmDecl {name := n.str "raw_eq", type := t, value := pf, levelParams := d.levelParams})
    own := own.insert n m
end WitsBounds.RawOps
