import Mathlib

/-- A position of the card puzzle with `n` piles: pile `i` holds a multiset of cards, and each
card is named by the pile where it starts. -/
abbrev PilePosition (n : ℕ) := Fin n → Multiset (Fin n)

/-- The starting position: pile `i` holds two copies of card `i`. -/
def pileStart (n : ℕ) : PilePosition n := fun i => {i, i}

/-- The target position with the order of the piles reversed: pile `i` holds two copies of
card `Fin.rev i`, the card that starts in the mirror pile. -/
def pileGoal (n : ℕ) : PilePosition n := fun i => {Fin.rev i, Fin.rev i}

/-- One move transposes a card `x` of pile `i` with a different card `y` of the adjacent
pile `j`, the pile just right of `i`. -/
def pileMove (n : ℕ) (p q : PilePosition n) : Prop :=
  ∃ i j : Fin n, j.val = i.val + 1 ∧ ∃ x ∈ p i, ∃ y ∈ p j, x ≠ y ∧
    q = Function.update (Function.update p i (y ::ₘ (p i).erase x)) j (x ::ₘ (p j).erase y)

/-- `pileRun n k p`: the positions `p 0, p 1, ..., p k` start at the starting position, finish
at the reversed position, and consecutive positions differ by one move. -/
def pileRun (n k : ℕ) (p : ℕ → PilePosition n) : Prop :=
  p 0 = pileStart n ∧ p k = pileGoal n ∧ ∀ t < k, pileMove n (p t) (p (t + 1))

/-- `pileSolvable n k`: some sequence of exactly `k` moves reverses the order of the piles. -/
def pileSolvable (n k : ℕ) : Prop :=
  ∃ p : ℕ → PilePosition n, pileRun n k p

/-- The least number of moves that reverse the order of the `n` piles (OEIS A013927). -/
noncomputable def pileReversalMoves (n : ℕ) : ℕ :=
  sInf {k : ℕ | pileSolvable n k}

/-- Winkler's bound, the least integer at least `n * (2 * n - 1) / 3`. -/
def winklerBound (n : ℕ) : ℕ :=
  (n * (2 * n - 1) + 2) / 3

/-- Conjecture of Ito, Teruyama and Yoshida: six is the only number of piles, from two on, for
which Winkler's bound is not attained. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → n ≠ 6 → pileReversalMoves n = winklerBound n
