import Mathlib.Init

def zhouPrime (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

def zhouEligible (p q : Nat) : Prop :=
  p < q ∧ zhouPrime q ∧ ∃ a b : Nat, q - p = 2 ^ a * 3 ^ b

def zhouTerm (p : Nat) : Prop :=
  ∃ (k : Nat) (f : Nat → Nat), f 0 = 2 ∧ f k = p ∧
    ∀ i : Nat, i < k → zhouEligible (f i) (f (i + 1)) ∧
      ∀ r : Nat, zhouEligible (f i) r → f (i + 1) ≤ r

def zhouCount (n c : Nat) : Prop :=
  ∃ ps : List Nat, ps.Nodup ∧ ps.length = c ∧
    ∀ p : Nat, p ∈ ps ↔ p ≤ n ∧ zhouTerm p ∧ zhouTerm (2 * n - p)

def wishpool_target_prop : Prop :=
  let counts : List Nat :=
    [0,1,1,1,2,1,2,2,2,2,3,3,3,2,3,2,4,4,2,3,4,3,4,5,4,3,5,3,4,6,3,5,6,2,
     5,6,5,5,7,4,5,8,5,4,9,4,5,7,3,6,8,5,6,8,6,7,10,6,6,12,4,5,10,3,6,8,5,
     5,7,6,8,10,5,5,11,3,7,9,4,7,9,4,5,11,8]
  ∀ i : Fin counts.length, zhouCount (i.val + 1) (counts.get i)
