module

public import WitsBounds.C3ProfBits

@[expose] public section

/- AI-assisted. A checked, ordered packed view of all states in one row.
   Prices and outgoing credits are complemented so every term in the
   packed linear combination has a nonnegative coefficient. -/
namespace ContactsV3.Hats.Check
set_option maxHeartbeats 2400000
set_option maxRecDepth 16384

structure Vec where
  n : ℕ
  p : ℕ
  l : ℕ
  loss : ℕ
  keep : ℕ

def capC : ℕ := 2^96
def capL : ℕ := 180000000

def Enc (v : Vec) (k : ℕ) (x : State) : Prop :=
  digit v.p k = x.p ∧ digit v.l k+x.lam = capL ∧
  digit v.loss k+x.credit = capC ∧ digit v.keep k+x.fee = x.credit

def Maxima (v : Vec) (k : ℕ) : Prop :=
  digit v.p k ≤ 2000000000000 ∧ digit v.l k ≤ capL ∧
    digit v.loss k ≤ capC ∧ digit v.keep k ≤ capC

def Before (v : Vec) (k t : ℕ) : Prop :=
  digit v.p k ≤ digit v.p t ∧ digit v.l k ≤ digit v.l t

structure Authentic (v : Vec) (xs : List State) : Prop where
  bound : ∀ k < v.n, Maxima v k
  sorted : ∀ k t, k ≤ t → t < v.n → Before v k t
  covers : ∀ x ∈ xs, ∃ k < v.n, Enc v k x

def scan (v : Vec) : List State → ℕ → ℕ → ℕ → Bool :=
  List.rec (motive:=fun _ => ℕ → ℕ → ℕ → Bool) (fun k _ _ => k == v.n)
    (fun x _ more k p l =>
       Nat.ble p x.p && Nat.ble l (digit v.l k) && Nat.ble x.p 2000000000000 &&
       (digit v.p k == x.p) && (digit v.l k + x.lam == capL) &&
       (digit v.loss k + x.credit == capC) && (digit v.keep k + x.fee == x.credit) &&
       more (k+1) x.p (digit v.l k))

theorem scan_ok {v : Vec} {xs : List State} {a p l : ℕ} (h : scan v xs a p l = true) :
    a ≤ v.n ∧
    (∀ k, a ≤ k → k < v.n → p ≤ digit v.p k ∧ l ≤ digit v.l k ∧ Maxima v k) ∧
    (∀ k t, a ≤ k → k ≤ t → t < v.n → Before v k t) ∧
    (∀ x ∈ xs, ∃ k < v.n, Enc v k x) := by
  induction xs generalizing a p l with
  | nil =>
    change (a == v.n) = true at h
    rw [beq_iff_eq] at h
    exact ⟨h.le,fun _ _ _ => by omega,fun _ _ _ _ _ => by omega,by simp⟩
  | cons x xs ih =>
    change (Nat.ble p x.p && Nat.ble l (digit v.l a) && Nat.ble x.p 2000000000000 &&
       (digit v.p a == x.p) && (digit v.l a + x.lam == capL) &&
       (digit v.loss a + x.credit == capC) && (digit v.keep a + x.fee == x.credit) &&
       scan v xs (a+1) x.p (digit v.l a)) = true at h
    simp only [Bool.and_eq_true,Nat.ble_eq,beq_iff_eq] at h
    obtain ⟨⟨⟨⟨⟨⟨⟨hp,hl⟩,hm⟩,he⟩,hf⟩,hg⟩,hh⟩,hi⟩ := h
    obtain ⟨ha,hb,hc,hd⟩ := ih hi
    refine ⟨by omega,?_,?_,?_⟩
    · intro k hk hk'
      rcases hk.eq_or_lt with rfl|h'
      · unfold Maxima
        exact ⟨by omega,hl,by omega,by omega,by omega,by omega⟩
      · have ht := hb k h' hk'
        exact ⟨hp.trans ht.1,hl.trans ht.2.1,ht.2.2⟩
    · intro k t hk hkt ht
      rcases hk.eq_or_lt with rfl|h'
      · rcases hkt.eq_or_lt with rfl|h''
        · exact ⟨le_rfl,le_rfl⟩
        · have hu := hb t h'' ht
          exact ⟨he.trans_le hu.1,hu.2.1⟩
      · exact hc k t h' hkt ht
    · intro y hy
      rcases List.mem_cons.mp hy with rfl|ht
      · exact ⟨a,ha,he,hf,hg,hh⟩
      · exact hd y ht

theorem authentic {v : Vec} {xs : List State} (h : scan v xs 0 0 0 = true) :
    Authentic v xs := by
  obtain ⟨_,hb,hc,hd⟩ := scan_ok h
  exact ⟨fun k hk => (hb k zero_le hk).2.2,fun k t => hc k t zero_le,hd⟩

def test (v : Vec) (A lo hi r u a b : ℕ) : Bool :=
  Nat.ble r (2^70) && Nat.ble u (2^80) && Nat.ble a (2^120) && Nat.ble b (2^120) &&
    probe (combine v.p v.l A (rep v.n) r u (flag+a-b)) lo hi

theorem test_ok {v : Vec} {xs : List State} (hv : Authentic v xs)
    {A lo hi r u a b k : ℕ} (hA : A = v.loss ∨ A = v.keep)
    (h : test v A lo hi r u a b = true) (hl : lo ≤ k) (hk : k < hi) (hn : k < v.n) :
    b ≤ digit v.p k*r + digit v.l k*u + digit A k + a := by
  simp only [test,Bool.and_eq_true,Nat.ble_eq] at h
  obtain ⟨⟨⟨⟨hr,hu⟩,ha⟩,hb⟩,hp⟩ := h
  have he := probe_ok hp hl hk
  rw [digit_combine,digit_rep hn,combine,one_mul] at he
  · unfold flag at *
    omega
  · intro t ht
    have htn := ht.trans_lt hn
    obtain ⟨hx,hy,hz,hw⟩ := hv.bound t htn
    have hc : digit A t ≤ capC := by rcases hA with rfl|rfl <;> assumption
    rw [digit_rep htn,combine,one_mul]
    have hi := Nat.mul_le_mul hx hr
    have hj := Nat.mul_le_mul hy hu
    unfold radix flag capC capL at *
    omega

theorem left_ok {v : Vec} {xs : List State} (hv : Authentic v xs)
    {lo hi r u a k : ℕ} {x : State} (hf : Enc v k x)
    (h : test v v.loss lo hi r u a (capC+capL*u) = true)
    (hl : lo ≤ k) (hk : k < hi) (hn : k < v.n) :
    x.credit + x.lam*u ≤ a + x.p*r := by
  have he := test_ok hv (.inl rfl) h hl hk hn
  obtain ⟨hp,hu,hc,_⟩ := hf
  rw [hp,← hu,← hc,add_mul] at he
  omega

theorem right_ok {v : Vec} {xs : List State} (hv : Authentic v xs)
    {lo hi r u a b k : ℕ} {y : State} (hf : Enc v k y)
    (h : test v v.keep lo hi r u a (b+capL*u) = true)
    (hl : lo ≤ k) (hk : k < hi) (hn : k < v.n) :
    y.fee+b+y.lam*u ≤ y.credit+a+y.p*r := by
  have he := test_ok hv (.inr rfl) h hl hk hn
  obtain ⟨hp,hu,_,hc⟩ := hf
  rw [hp,← hu,add_mul] at he
  omega

end ContactsV3.Hats.Check
