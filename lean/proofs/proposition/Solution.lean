-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Measurement.RotationBoxes.SpinOneRotationBoxes

open Matrix
open scoped BigOperators ComplexOrder Matrix MatrixOrder
open D5.S3.Quantum.Foundation.FiniteStateChannel (DensityState)
open D5.S3.Quantum.Measurement.RotationBoxes.SpinOneRotationBoxes (QuantumSpinOne)

private theorem spinOneQuantum_iff {A : Type} [Fintype A] (p : A → ℝ → ℝ) :
    QuantumSpinOne p ↔ SpinOneRotationTarget.QuantumSpinOne p := by
  constructor
  · rintro ⟨m, ρ, E, hE, hp⟩
    have hPos : (CStarMatrix.ofMatrix.symm ρ.1).PosSemidef :=
      Matrix.nonneg_iff_posSemidef.mp
        (map_nonneg CStarMatrix.ofMatrixStarAlgEquiv.symm ρ.2.1)
    exact ⟨m, CStarMatrix.ofMatrix.symm ρ.1, hPos, ρ.2.2, E, hE, hp⟩
  · rintro ⟨m, ρ, hPos, hTrace, E, hE, hp⟩
    let σ : DensityState (SpinOneRotationTarget.Basis m) :=
      ⟨CStarMatrix.ofMatrix ρ, map_nonneg CStarMatrix.ofMatrixStarAlgEquiv hPos.nonneg, hTrace⟩
    refine ⟨m, σ, E, hE, ?_⟩
    intro a θ
    change Matrix.trace
      (SpinOneRotationTarget.rotation m θ *
        CStarMatrix.ofMatrix.symm (CStarMatrix.ofMatrix ρ) *
        (SpinOneRotationTarget.rotation m θ)ᴴ * E a) = (p a θ : ℂ)
    simpa only [Equiv.symm_apply_apply] using hp a θ

theorem wishpool_solution : wishpool_target_prop := by
  intro A _ hA p
  have h : QuantumSpinOne p ↔ SpinOneRotationTarget.RotationSpinOne p :=
    D5.S3.Quantum.Measurement.RotationBoxes.SpinOneRotationBoxes.result A hA p
  exact (spinOneQuantum_iff p).symm.trans h
