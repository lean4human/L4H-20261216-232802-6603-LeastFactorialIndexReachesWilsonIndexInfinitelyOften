import Mathlib

def wishpool_target_prop : Prop :=
  -- For prime p, Wilson's theorem gives the witness p - 1.
  -- Nat.factorial 0 = 1, so the least index at p = 2 is 0.
  let f : ℕ → ℕ := fun p => sInf {n : ℕ | p ∣ n.factorial + 1}
  Set.Infinite {p : ℕ | p.Prime ∧ f p = p - 1}
