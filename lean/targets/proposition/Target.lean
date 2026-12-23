import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Nat.Nth
import Mathlib.Data.Set.Card

noncomputable def rocchelliPrime (n : ℕ) : ℕ := Nat.nth Nat.Prime (n - 1)

noncomputable def rocchelliProduct (n : ℕ) : ℕ :=
  ((List.range n).map (fun i => Nat.nth Nat.Prime i)).prod

def rocchelliDivisor (n d : ℕ) : Prop :=
  0 < d ∧ d ∣ rocchelliProduct n ∧ d < rocchelliPrime n

def rocchelliPrimes (n : ℕ) : Set ℕ :=
  {r | Nat.Prime r ∧ ∃ d : ℕ, rocchelliDivisor n d ∧ r + d = rocchelliProduct n / d}

noncomputable def rocchelliCount (n : ℕ) : ℕ := (rocchelliPrimes n).ncard

def rocchelliTable : List ℕ :=
  [0,1,3,4,4,6,6,8,7,4,4,1,10,10,5,8,8,5,4,7,6,8,2,10,10,5,3,5,5,3,5,0,10,11,6,11,6,10,15,4,7,8,5,4,10,9,7,6,6,5,6,3,6,3,9,5,7,5,8,3,8,8,4,8,6,6,12,6,6,7,5,9,5,3,8,9,4,9,13,3,2,10,11,5,7,6,6,7,8,8,13,7,4,8,3,8,8,8,11,4,7,4,9,6,4,7,9,6,11,8,9,8,6,6,8,5,14,9,5,9,6,5,3,8,5,11,12,5,7,7,5,6,8,9,8,8,5,4,2,5,10,9,6,6,7,9,6,7,4,7,5,6,10,6,9,7,5,8,10,4,11,7,9,4,8,3,12,18,8,6,7,7,6,6,3,9,12,10,12,13,6,9,4,10,6,11,11,11,10,8,8,10,11,9,7,7,5,7,10,3,11,13,8,7,11,2,7,5,7,18,5,5,10,10,6,9,5,5,8,5,7,8,11,9,9,8,2,4,7,9,10,8,10,8,10,6,6,9,11,5,8,10,2,14,9,6,11,10,9,10]

def wishpool_target_prop : Prop :=
  (∀ i : ℕ, i < 250 → rocchelliTable[i]? = some (rocchelliCount (i + 1))) ∧
  (rocchelliProduct 2 = 6 ∧ rocchelliPrime 2 = 3 ∧
    (∀ d : ℕ, rocchelliDivisor 2 d ↔ d ∈ [1,2]) ∧
    6 / 1 - 1 = 5 ∧ 6 / 2 - 2 = 1 ∧ ¬ Nat.Prime 1 ∧
    rocchelliPrimes 2 = {5} ∧ rocchelliCount 2 = 1) ∧
  (rocchelliProduct 3 = 30 ∧ rocchelliPrime 3 = 5 ∧
    (∀ d : ℕ, rocchelliDivisor 3 d ↔ d ∈ [1,2,3]) ∧
    30 / 1 - 1 = 29 ∧ 30 / 2 - 2 = 13 ∧ 30 / 3 - 3 = 7 ∧
    rocchelliPrimes 3 = {29,13,7} ∧ rocchelliCount 3 = 3)
