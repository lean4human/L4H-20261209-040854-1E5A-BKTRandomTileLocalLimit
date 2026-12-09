import Mathlib.Data.Fintype.BigOperators
import Mathlib.Topology.Instances.Real.Lemmas

/-- The box with coordinates in {1, ..., n}. -/
def BKTRandomTile.box (d n : ℕ) : Finset (Fin d → ℤ) :=
  Fintype.piFinset fun _ => Finset.Icc (1 : ℤ) (n : ℤ)

/-- The translates indexed by T partition the entire lattice. -/
def BKTRandomTile.Tiles {d : ℕ} (S : Finset (Fin d → ℤ)) : Prop :=
  ∃ T : Set (Fin d → ℤ), ∀ y : Fin d → ℤ, ∃! t, t ∈ T ∧ y - t ∈ S

/-- Each tile contained in the box appears once, regardless of its translation sets. -/
noncomputable def BKTRandomTile.tiles (d n : ℕ) : Finset (Finset (Fin d → ℤ)) := by
  classical
  exact (BKTRandomTile.box d n).powerset.filter BKTRandomTile.Tiles

/-- The closed radius-r ball for nearest-neighbor lattice distance. -/
def BKTRandomTile.ball (d r : ℕ) : Finset (Fin d → ℤ) :=
  (Fintype.piFinset fun _ : Fin d => Finset.Icc (-(r : ℤ)) (r : ℤ)).filter
    fun u => (∑ i : Fin d, (u i).natAbs) ≤ r

/-- A uniform pair consisting of a center and a tile induces a pattern on the ball. -/
noncomputable def BKTRandomTile.patternProbability (d n r : ℕ)
    (pattern : BKTRandomTile.ball d r → Bool) : ℝ := by
  classical
  let samples := (BKTRandomTile.box d n) ×ˢ (BKTRandomTile.tiles d n)
  let matching := samples.filter fun (x, S) =>
    ∀ u : BKTRandomTile.ball d r, (x + u.val ∈ S) ↔ pattern u = true
  exact (matching.card : ℝ) / (samples.card : ℝ)

/-- Benjamini–Kozma–Tzalik, arXiv:2303.07956v2, Conjecture 5. -/
def wishpool_target_prop : Prop :=
  ∀ (d r : ℕ), 1 ≤ d → 1 ≤ r →
    ∀ pattern : BKTRandomTile.ball d r → Bool,
      Filter.Tendsto (fun n => BKTRandomTile.patternProbability d n r pattern)
        Filter.atTop
        (nhds (∏ u : BKTRandomTile.ball d r,
          if pattern u then (1 : ℝ) / 3 else (2 : ℝ) / 3))
