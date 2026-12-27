module

public import WitsBounds.C3ProfData

@[expose] public section

/- AI-assisted. Verify many exact integer inequalities at once via
   independent 128-bit digits and an explicit no-carry proof. -/
namespace ContactsV3.Hats.Check
set_option maxHeartbeats 1800000
set_option maxRecDepth 16384

def radix : ℕ := 2^128
def flag : ℕ := 2^127
def rep (n : ℕ) : ℕ := ((1 <<< (128*n))-1)/(radix-1)
def tail (u k : ℕ) := u >>> (128*k)
def digit (u k : ℕ) := tail u k % radix

theorem rep_formula (n : ℕ) : (radix-1)*rep n + 1 = radix^n := by
  have he : ∃ z, (radix-1)*z+1 = radix^n := by
    induction n with
    | zero => exact ⟨0,by simp⟩
    | succ n ih =>
      obtain ⟨z,hz⟩ := ih
      refine ⟨1+radix*z,?_⟩
      rw [pow_succ,← hz]
      have hr : 1 ≤ radix := by decide
      rw [mul_add,mul_one,← mul_assoc,mul_comm _ radix,mul_assoc,add_right_comm,Nat.sub_add_cancel hr]
      ring
  obtain ⟨z,hz⟩ := he
  have hh : (1:ℕ) <<< (128*n) = radix^n := by rw [Nat.shiftLeft_eq,one_mul,pow_mul]; rfl
  unfold rep
  rw [hh,← hz,Nat.add_sub_cancel,Nat.mul_div_cancel_left _ (by decide : 0 < radix-1)]

theorem rep_succ (n : ℕ) : rep (n+1) = 1 + radix*rep n := by
  apply Nat.eq_of_mul_eq_mul_left (by decide : 0 < radix-1)
  apply Nat.add_right_cancel (m:=1)
  rw [rep_formula,pow_succ,← rep_formula n]
  have hr : 1 ≤ radix := by decide
  rw [mul_add,mul_one,← mul_assoc,mul_comm _ radix,mul_assoc,add_right_comm,Nat.sub_add_cancel hr]
  ring

@[simp] theorem tail_zero (u : ℕ) : tail u 0 = u := by simp [tail]

theorem tail_succ (u k : ℕ) : tail u (k+1) = tail u k / radix := by
  simp only [tail,Nat.shiftRight_eq_div_pow,radix,Nat.div_div_eq_div_mul,Nat.mul_succ,pow_add]

theorem split_tail (u k : ℕ) : tail u k = digit u k + radix*tail u (k+1) := by
  rw [tail_succ,digit,add_comm,Nat.div_add_mod]

theorem rep_tail {n k : ℕ} (hk : k ≤ n) : tail (rep n) k = rep (n-k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [tail_succ,ih (by omega),show n-k = n-(k+1)+1 by omega,rep_succ,
      Nat.add_mul_div_left _ _ (by decide : 0 < radix),Nat.div_eq_of_lt (by decide : 1 < radix),zero_add]

theorem digit_rep {n k : ℕ} (hk : k < n) : digit (rep n) k = 1 := by
  rw [digit,rep_tail hk.le,show n-k = n-(k+1)+1 by omega,rep_succ,Nat.add_mul_mod_self_left,
    Nat.mod_eq_of_lt (by decide : 1 < radix)]

def combine (P L A O r u c : ℕ) := P*r + L*u + A + O*c

theorem split_comb (P L A O r u c k : ℕ) :
    combine (tail P k) (tail L k) (tail A k) (tail O k) r u c =
      combine (digit P k) (digit L k) (digit A k) (digit O k) r u c +
      radix*combine (tail P (k+1)) (tail L (k+1)) (tail A (k+1)) (tail O (k+1)) r u c := by
  rw [split_tail P k,split_tail L k,split_tail A k,split_tail O k]
  unfold combine
  ring

theorem digit_combine {P L A O r u c k : ℕ}
    (h : ∀ l ≤ k, combine (digit P l) (digit L l) (digit A l) (digit O l) r u c < radix) :
    digit (combine P L A O r u c) k =
      combine (digit P k) (digit L k) (digit A k) (digit O k) r u c := by
  have he : tail (combine P L A O r u c) k =
      combine (tail P k) (tail L k) (tail A k) (tail O k) r u c := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [tail_succ,ih (fun l hl => h l (by omega)),split_comb,
        Nat.add_mul_div_left _ _ (by decide : 0 < radix),Nat.div_eq_of_lt (h k (by omega)),zero_add]
  rw [digit,he,split_comb,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (h k le_rfl)]

theorem at_flag (a k : ℕ) :
    (digit a k).testBit 127 = a.testBit (128*k+127) := by
  rw [digit,radix,Nat.testBit_mod_two_pow,tail,Nat.testBit_shiftRight]
  simp

theorem flag_rep {n k : ℕ} (hk : k < n) :
    (rep n * flag).testBit (128*k+127) = true := by
  have hh : digit (rep n * flag) k = flag := by
    have he := digit_combine (P:=0) (L:=0) (A:=0) (O:=rep n) (r:=0) (u:=0) (c:=flag) (k:=k)
      (by
        intro l hl
        rw [digit_rep (hl.trans_lt hk)]
        simp only [combine,digit,tail,Nat.zero_shiftRight,Nat.zero_mod,mul_zero,zero_add,one_mul]
        decide)
    rw [digit_rep hk] at he
    simpa only [combine,show digit 0 k = 0 by simp [digit,tail],mul_zero,zero_add,one_mul] using he
  rw [← at_flag,hh]
  decide

def probe (z lo hi : ℕ) : Bool :=
  let mask := rep (hi-lo) * flag
  ((tail z lo) &&& mask) == mask

theorem probe_ok {z lo hi k : ℕ} (h : probe z lo hi = true) (ha : lo ≤ k) (hb : k < hi) :
    flag ≤ digit z k := by
  simp only [probe,beq_iff_eq] at h
  have hh := congrArg (fun v : ℕ => v.testBit (128*(k-lo)+127)) h
  try dsimp only at hh
  rw [Nat.testBit_and,flag_rep (by omega : k-lo < hi-lo),Bool.and_true,tail,Nat.testBit_shiftRight,
    show 128*lo + (128*(k-lo)+127) = 128*k+127 by omega,← at_flag,
    Nat.testBit_eq_decide_div_mod_eq,decide_eq_true_eq] at hh
  by_contra! hn
  unfold flag at hn
  rw [Nat.div_eq_of_lt hn] at hh
  contradiction

end ContactsV3.Hats.Check
