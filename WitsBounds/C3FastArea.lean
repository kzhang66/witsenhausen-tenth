module
public import WitsBounds.C3AreaRows
public import WitsBounds.C3FastRun
@[expose] public section
/-! AI-assisted. `ready` and `scanFees` in one pass over the packed records, with natural numbers only. -/
namespace ContactsV3.Hats.Fast
open ContactsV3.Hats.Check (pos neg posM negM poly_pn amount_pn shift pos0 neg0 neg1 horner dot)
set_option maxHeartbeats 300000
set_option maxRecDepth 60000
def fee2 (M : Moments) (l p e f a b p0 p1 p2 n0 n1 : ℕ) : Bool :=
  Nat.ble (a+1) b && Nat.ble b 6001 &&
  Nat.ble (horner n0 n1 40000000000 a+1) (horner p0 p1 p2 a) &&
  Nat.ble (horner n0 n1 40000000000 (b-1)+1) (horner p0 p1 p2 (b-1)) &&
  ((a == 0) || Nat.ble (horner p0 p1 p2 (a-1)) (horner n0 n1 40000000000 (a-1))) &&
  ((b == 6001) || Nat.ble (horner p0 p1 p2 b) (horner n0 n1 40000000000 b)) &&
  Nat.ble ((dot p0 p1 p2 (M.z b) (M.p b) (M.q b) + dot n0 n1 40000000000 (M.z a) (M.p a) (M.q a)) -
    (dot p0 p1 p2 (M.z a) (M.p a) (M.q a) + dot n0 n1 40000000000 (M.z b) (M.p b) (M.q b)) + 40000000*(p*l+e)) f
def fee1 (M : Moments) (i l p e f a b : ℕ) : Bool :=
  fee2 M l p e f a b (pos0 i l) (80000000000*i) (400*Y l) (neg0 i l) (neg1 i l)

theorem pos_horner (i l s : ℕ) : horner (pos0 i l) (80000000000*i) (400*Y l) s = pos i l 1 s (s*s) := by
  unfold horner pos0 pos; ring
theorem neg_horner (i l s : ℕ) : horner (neg0 i l) (neg1 i l) 40000000000 s = neg i l 1 s (s*s) := by
  unfold horner neg0 neg1 neg; ring
theorem pos_dot (M : Moments) (i l s : ℕ) :
    dot (pos0 i l) (80000000000*i) (400*Y l) (M.z s) (M.p s) (M.q s) = posM M i l s := by
  unfold dot pos0 posM pos; ring
theorem neg_dot (M : Moments) (i l s : ℕ) :
    dot (neg0 i l) (neg1 i l) 40000000000 (M.z s) (M.p s) (M.q s) = negM M i l s := by
  unfold dot neg0 neg1 negM neg; ring

theorem fee1_eq (M : Moments) (i : ℕ) (x : State) (a b : ℕ) :
    fee1 M i x.lam x.p x.pen x.fee a b = feeOK M i x a b := by
  have hs : ((posM M i x.lam b + negM M i x.lam a) - (posM M i x.lam a + negM M i x.lam b) : ℕ) =
      (span M i x.lam a b).toNat := by
    rw [span,amount_pn,amount_pn]; omega
  unfold fee1 fee2
  rw [pos_dot,pos_dot,neg_dot,neg_dot,hs]
  simp only [pos_horner,neg_horner]
  rw [Bool.eq_iff_iff,feeOK]
  simp only [Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq,Nat.ble_eq,decide_eq_true_eq,cuts,poly_pn]
  refine and_congr ?_ Iff.rfl
  constructor
  · rintro ⟨⟨⟨⟨⟨h1,h2⟩,h3⟩,h4⟩,h5⟩,h6⟩
    exact ⟨h1,h2,by omega,by omega,h5.imp id (fun h => by omega),h6.imp id (fun h => by omega)⟩
  · rintro ⟨h1,h2,h3,h4,h5,h6⟩
    exact ⟨⟨⟨⟨⟨h1,h2⟩,by omega⟩,by omega⟩,h5.imp id (fun h => by omega)⟩,h6.imp id (fun h => by omega)⟩

def link2 (dp dl e E : ℕ) : Bool := Nat.ble (dp*dl) (4*e) && Nat.ble (dp*dl) (4*E)
def link1 (p l e P L E : ℕ) : Bool := Nat.ble (p+1) P && Nat.ble L l && link2 (P-p) (l-L) e E
theorem link1_eq (a b : State) : link1 a.p a.lam a.pen b.p b.lam b.pen = link a b := by
  rw [Bool.eq_iff_iff]
  simp only [link1,link2,link,Bool.and_eq_true,Nat.ble_eq,decide_eq_true_eq]
  constructor
  · rintro ⟨⟨h1,h2⟩,h3,h4⟩; exact ⟨h1,h2,h3,h4⟩
  · rintro ⟨h1,h2,h3,h4⟩; exact ⟨⟨h1,h2⟩,h3,h4⟩

def step2 (M : Moments) (i : ℕ) (more : ℕ → ℕ → ℕ → ℕ → ℕ → Bool) (p l e x u P L E : ℕ) : Bool :=
  link1 p l e P L E && fee1 M i L P E (Label.fee x) (start u) («stop» u) && more P L E (x >>> 384) (u >>> 106)
def walk (M : Moments) (i : ℕ) : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → Bool :=
  Nat.rec (motive := fun _ => ℕ → ℕ → ℕ → ℕ → ℕ → Bool) (fun _ l _ _ _ => l == 0)
    (fun _ more p l e x u => step2 M i more p l e x u (Label.mass x) (Label.price x) (u % 1208925819614629174706176))
theorem walk_eq (M : Moments) (i n : ℕ) (a : State) (x u : ℕ) :
    walk M i n a.p a.lam a.pen x u = (chain a (decode n x u) && scanFees M i n x u) := by
  induction n generalizing a x u with
  | zero => change (a.lam == 0) = ((a.lam == 0) && true); rw [Bool.and_true]
  | succ n ih =>
    change (link1 a.p a.lam a.pen (state x u).p (state x u).lam (state x u).pen &&
      fee1 M i (state x u).lam (state x u).p (state x u).pen (state x u).fee (start u) («stop» u) &&
      walk M i n (state x u).p (state x u).lam (state x u).pen (x >>> 384) (u >>> 106)) =
      ((link a (state x u) && chain (state x u) (decode n (x >>> 384) (u >>> 106))) &&
        (feeOK M i (state x u) (start u) («stop» u) && scanFees M i n (x >>> 384) (u >>> 106)))
    rw [ih,link1_eq,fee1_eq]
    ac_rfl
def rowFast (M : Moments) (i m x u : ℕ) : Bool :=
  (Label.mass x == 0) && fee1 M i (Label.price x) (Label.mass x) (u % 1208925819614629174706176) (Label.fee x) (start u) («stop» u) &&
    walk M i m (Label.mass x) (Label.price x) (u % 1208925819614629174706176) (x >>> 384) (u >>> 106)
theorem rowFast_eq (M : Moments) (i m x u : ℕ) :
    rowFast M i m x u = (ready (decode (m+1) x u) && scanFees M i (m+1) x u) := by
  change (((state x u).p == 0) && fee1 M i (state x u).lam (state x u).p (state x u).pen (state x u).fee (start u) («stop» u) &&
      walk M i m (state x u).p (state x u).lam (state x u).pen (x >>> 384) (u >>> 106)) =
    ((((state x u).p == 0) && chain (state x u) (decode m (x >>> 384) (u >>> 106))) &&
      (feeOK M i (state x u) (start u) («stop» u) && scanFees M i m (x >>> 384) (u >>> 106)))
  rw [walk_eq,fee1_eq]
  ac_rfl
#raw rowFast stop sums
noncomputable def rowQuick (i m x u : ℕ) : Bool := rowFast.raw sums.raw i m x u
theorem rowQuick_ok {i m x u : ℕ} (h : rowQuick i m x u = true) :
    ready (decode (m+1) x u) = true ∧ scanFees sums i (m+1) x u = true := by
  unfold rowQuick at h
  rw [rowFast.raw_eq,sums.raw_eq,rowFast_eq,Bool.and_eq_true] at h
  exact h
end ContactsV3.Hats.Fast
