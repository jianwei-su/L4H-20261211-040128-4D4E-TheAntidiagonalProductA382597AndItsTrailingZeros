import Mathlib

-- Source eq. (matrix), 1-based indices: M(n)_{ij} = j + n(i-1) for i odd, n i - j + 1 for i even.
def serpEntry (n i j : ℕ) : ℤ :=
  if i % 2 = 1 then (j : ℤ) + (n : ℤ) * ((i : ℤ) - 1) else (n : ℤ) * i - j + 1

-- A382597: product of the main antidiagonal entries M(n)_{i,n+1-i}, 1 ≤ i ≤ n (Q_0 = 1).
def antiProd (n : ℕ) : ℤ := ∏ i ∈ Finset.Icc 1 n, serpEntry n i (n + 1 - i)

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, antiProd n =
      (∏ i ∈ (Finset.Icc 1 n).filter (fun i => i % 2 = 1), (((n : ℤ) - 1) * i + 1)) *
      (∏ i ∈ (Finset.Icc 1 n).filter (fun i => i % 2 = 0), (((n : ℤ) + 1) * i - n))) ∧
  (∀ n : ℕ, (10 : ℤ) ∣ antiProd n ↔ (n % 2 = 0 ∧ n ≠ 0 ∧ n ≠ 2 ∧ n ≠ 6))
