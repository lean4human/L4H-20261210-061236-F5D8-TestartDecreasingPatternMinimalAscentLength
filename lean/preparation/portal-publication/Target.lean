import Mathlib

/-- Count adjacent ascents with both positions strictly before the given position. -/
def testartAscentCountBefore {n : ℕ} (word : Fin n → ℕ) (i : Fin n) : ℕ :=
  (Finset.univ.filter fun pair : Fin n × Fin n =>
    pair.1.val + 1 = pair.2.val ∧ pair.2 < i ∧ word pair.1 < word pair.2).card

/-- The first term is zero and later terms use the ascent count of the preceding prefix. -/
def testartIsAscentSequence {n : ℕ} (word : Fin n → ℕ) : Prop :=
  ∀ i : Fin n, word i ≤ (if i.val = 0 then 0 else 1 + testartAscentCountBefore word i)

/-- Every value below a used value is also used. -/
def testartUsesInitialAlphabet {n : ℕ} (word : Fin n → ℕ) : Prop :=
  ∀ i : Fin n, ∀ a : ℕ, a ≤ word i → ∃ j : Fin n, word j = a

/-- Strict comparisons in both directions determine the order and ties of the subsequence. -/
def testartContainsPattern {m n : ℕ} (pattern : Fin m → ℕ) (word : Fin n → ℕ) : Prop :=
  ∃ positions : Fin m → Fin n, StrictMono positions ∧
    ∀ i j : Fin m, pattern i < pattern j ↔ word (positions i) < word (positions j)

/-- Minimality for the decreasing pattern is tested against all shorter ascent sequences. -/
def testartMinimalAscentForDecrease (k : ℕ) {n : ℕ} (word : Fin n → ℕ) : Prop :=
  let pattern : Fin k → ℕ := fun i => k - 1 - i.val
  testartIsAscentSequence word ∧
    testartUsesInitialAlphabet word ∧
    testartContainsPattern pattern word ∧
    ∀ (m : ℕ) (shorter : Fin m → ℕ), m < n →
      testartIsAscentSequence shorter →
      testartContainsPattern pattern shorter →
      ¬ testartContainsPattern shorter word

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k →
    (∀ (n : ℕ) (word : Fin n → ℕ),
      testartMinimalAscentForDecrease k word → n ≤ k ^ 2 + 2 * k - 2) ∧
    (∃ word : Fin (k ^ 2 + 2 * k - 2) → ℕ, testartMinimalAscentForDecrease k word)
