import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Complex.Order
import Mathlib.Analysis.Normed.Lp.PiLp
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Order.ConditionallyCompleteLattice.Indexed

open Matrix
open scoped BigOperators ComplexOrder

private abbrev FockIndex (N : ℕ) := Fin (N + 1)
private abbrev FockMatrix (N : ℕ) := Matrix (FockIndex N) (FockIndex N) ℂ

/-- The mean photon number on the Fock levels from zero through `N`. -/
noncomputable def twoPointMeanPhoton {N : ℕ} (ψ : FockIndex N → ℂ) : ℝ :=
  ∑ n, (n.val : ℝ) * Complex.normSq (ψ n)

/-- The Kraus operator for losing `l` photons, parametrized by loss probability. -/
noncomputable def twoPointLossKraus {N : ℕ} (l : FockIndex N) (loss : ℝ) :
    FockMatrix N :=
  Matrix.of fun r c =>
    if r.val + l.val = c.val then
      if l.val ≤ c.val then
        Complex.ofReal
          (Real.sqrt (Nat.choose c.val l.val) *
            (Real.sqrt (1 - loss)) ^ (c.val - l.val) * (Real.sqrt loss) ^ l.val)
      else 0
    else 0

/-- The pure-loss output of a pure probe at transmissivity `τ`. -/
noncomputable def twoPointOutput {N : ℕ} (τ : ℝ) (ψ : FockIndex N → ℂ) :
    FockMatrix N :=
  ∑ l : FockIndex N, twoPointLossKraus l (1 - τ) * vecMulVec ψ (star ψ) *
    (twoPointLossKraus l (1 - τ))ᴴ

/-- The prior-weighted output moment of order `k`. -/
noncomputable def twoPointMoment {N : ℕ} (q τ₀ τ₁ : ℝ) (ψ : FockIndex N → ℂ)
    (k : ℕ) : FockMatrix N :=
  ((q * τ₀ ^ k : ℝ) : ℂ) • twoPointOutput τ₀ ψ +
    (((1 - q) * τ₁ ^ k : ℝ) : ℂ) • twoPointOutput τ₁ ψ

def twoPointFinitePOVM {N m : ℕ} (E : Fin m → FockMatrix N) : Prop :=
  (∀ k, (E k).PosSemidef) ∧ ∑ k, E k = 1

noncomputable def twoPointRisk {N m : ℕ} (q τ₀ τ₁ : ℝ) (ψ : FockIndex N → ℂ)
    (E : Fin m → FockMatrix N) (x : Fin m → ℝ) : ℝ :=
  ∑ k, (E k * (((x k ^ 2 : ℝ) : ℂ) • twoPointMoment q τ₀ τ₁ ψ 0 -
    (((2 * x k : ℝ) : ℂ) • twoPointMoment q τ₀ τ₁ ψ 1) +
      twoPointMoment q τ₀ τ₁ ψ 2)).trace.re

/-- The infimum over every finite outcome count, POVM and real estimator. -/
noncomputable def twoPointMMSE {N : ℕ} (q τ₀ τ₁ : ℝ) (ψ : FockIndex N → ℂ) : ℝ :=
  sInf {r : ℝ | ∃ (m : ℕ) (E : Fin m → FockMatrix N) (x : Fin m → ℝ),
    twoPointFinitePOVM E ∧ r = twoPointRisk q τ₀ τ₁ ψ E x}

/-- The state from Eqs. (27)–(29), with the phase rotation of Eq. (33). -/
noncomputable def twoPointInBetween (nbar φ : ℝ) : FockIndex ⌈nbar⌉₊ → ℂ :=
  let c := Real.sqrt (1 - (⌈nbar⌉₊ : ℝ) + nbar)
  let a := Real.sqrt (1 - c ^ 2)
  fun n => Complex.exp (Complex.I * ((φ * n.val : ℝ) : ℂ)) *
    (if n.val = ⌈nbar⌉₊ - 1 then (a : ℂ)
      else if n.val = ⌈nbar⌉₊ then (c : ℂ) else 0)

/-- Finite-Fock-input conjecture of Zhou, Bash, Guha and Gagatsos, §V, p. 4. -/
def wishpool_target_prop : Prop :=
  ∀ (q τ₀ τ₁ nbar : ℝ), q ∈ Set.Icc 0 1 → τ₀ ∈ Set.Icc 0 1 →
    τ₁ ∈ Set.Icc 0 1 → 0 < nbar →
    ∀ (N : ℕ) (ψ : FockIndex N → ℂ), ‖WithLp.toLp 2 ψ‖ = 1 →
      twoPointMeanPhoton ψ = nbar →
        ∃ φ : ℝ, twoPointMMSE q τ₀ τ₁ (twoPointInBetween nbar φ) ≤ twoPointMMSE q τ₀ τ₁ ψ
