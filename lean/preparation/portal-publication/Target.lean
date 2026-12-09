import Mathlib

open scoped BigOperators ComplexOrder Kronecker MatrixOrder

abbrev QutritDivisibility.Mat (d : ℕ) := Matrix (Fin d) (Fin d) ℂ

open QutritDivisibility

abbrev QutritDivisibility.Map (d : ℕ) := Mat d →ₗ[ℂ] Mat d

/- The matrix-map tensor construction specializes the Physlib definition
   (Copyright (c) 2025 Alex Meiburg, Apache-2.0) as used by TrureTuring's
   D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf.MatrixMap.kron. -/
noncomputable def QutritDivisibility.kron {m n : ℕ} (F : Map m) (G : Map n) :
    Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ →ₗ[ℂ]
      Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ :=
  let basis := (Matrix.stdBasis ℂ (Fin m) (Fin m)).tensorProduct
    (Matrix.stdBasis ℂ (Fin n) (Fin n))
  let tensorMatrix := LinearMap.toMatrix basis basis (TensorProduct.map F G)
  let reindex := Equiv.prodProdProdComm (Fin m) (Fin m) (Fin n) (Fin n)
  let matrixBasis := Matrix.stdBasis ℂ (Fin m × Fin n) (Fin m × Fin n)
  Matrix.toLin matrixBasis matrixBasis (Matrix.reindex reindex reindex tensorMatrix)

def QutritDivisibility.IsPositive {d : ℕ} (F : Map d) : Prop :=
  ∀ ⦃X : Mat d⦄, X.PosSemidef → (F X).PosSemidef

def QutritDivisibility.IsTracePreserving {d : ℕ} (F : Map d) : Prop :=
  ∀ X : Mat d, (F X).trace = X.trace

def QutritDivisibility.IsCPTP (F : Map 3) : Prop :=
  (∀ (n : ℕ) ⦃X : Matrix (Fin 3 × Fin n) (Fin 3 × Fin n) ℂ⦄,
    X.PosSemidef → (kron F (LinearMap.id : Map n) X).PosSemidef) ∧
  IsTracePreserving F

def QutritDivisibility.IsUnitaryChannel (F : Map 3) : Prop :=
  ∃ U : Matrix.unitaryGroup (Fin 3) ℂ, ∀ X : Mat 3,
    F X = (U : Mat 3) * X * (U : Mat 3).conjTranspose

def QutritDivisibility.IsDivisible (F : Map 3) : Prop :=
  ∃ G H : Map 3, IsCPTP G ∧ IsCPTP H ∧ F = G.comp H ∧
    ¬ IsUnitaryChannel G ∧ ¬ IsUnitaryChannel H

noncomputable def QutritDivisibility.transferMatrix (F : Map 3) :=
  LinearMap.toMatrix (Matrix.stdBasis ℂ (Fin 3) (Fin 3))
    (Matrix.stdBasis ℂ (Fin 3) (Fin 3)) F

def QutritDivisibility.IsPDivisibleMap (E : ℝ → Map 3) : Prop :=
  E 0 = LinearMap.id ∧
    (∀ t, 0 ≤ t → IsCPTP (E t)) ∧
    ContinuousOn (fun t => transferMatrix (E t)) (Set.Ici (0 : ℝ)) ∧
    (∀ t s, 0 ≤ t → t < s → ∃ V : Map 3, (IsPositive V ∧ IsTracePreserving V) ∧
      (E s = V.comp (E t) ∨ E s = (E t).comp V))

def QutritDivisibility.pDivisibleSet : Set (Map 3) :=
  {F | transferMatrix F ∈ closure {M | ∃ E, IsPDivisibleMap E ∧ ∃ t, 0 ≤ t ∧
    M = transferMatrix (E t)}}

def QutritDivisibility.IsSeparable {m n : ℕ}
    (W : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Prop :=
  ∃ k : ℕ, ∃ A : Fin k → Mat m, ∃ B : Fin k → Mat n,
    (∀ i, (A i).PosSemidef ∧ (B i).PosSemidef) ∧ W = ∑ i : Fin k, A i ⊗ₖ B i

def QutritDivisibility.IsEntanglementBreaking (F : Map 3) : Prop :=
  ∀ (n : ℕ) (rho : Matrix (Fin n × Fin 3) (Fin n × Fin 3) ℂ),
    rho.PosSemidef → rho.trace = 1 →
      IsSeparable (kron (LinearMap.id : Map n) F rho)

/-- Davalos, Ziman and Pineda, arXiv:1812.11437v4, abstract, qutrit case. -/
def wishpool_target_prop : Prop :=
  ∀ F : Map 3, IsCPTP F → IsDivisible F → F ∉ pDivisibleSet → IsEntanglementBreaking F
