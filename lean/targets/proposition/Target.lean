import Mathlib

open Matrix
open scoped BigOperators

/-- The polynomial invariant of Eq. (8), with qubit order A, B, C. -/
noncomputable def gingrichPolyInvariant {n : ℕ}
    (σ τ : Equiv.Perm (Fin n)) (ψ : (Fin 3 → Fin 2) → ℂ) : ℂ :=
  ∑ x : Fin n → (Fin 3 → Fin 2), ∏ r, ψ (x r) * star (ψ ![x r 0, x (σ r) 1, x (τ r) 2])

/-- The proposed monotone of Eq. (31), with the permutations of Eq. (10). -/
noncomputable def gingrichSigmaABC (ψ : (Fin 3 → Fin 2) → ℂ) : ℂ :=
  let swap := Equiv.swap (0 : Fin 2) 1
  let cycle := finRotate 3
  3 - (gingrichPolyInvariant 1 swap ψ + gingrichPolyInvariant swap 1 ψ +
      gingrichPolyInvariant swap swap ψ) * gingrichPolyInvariant cycle cycle.symm ψ

/-- Apply a matrix on qubit j and identities on the other qubits. -/
noncomputable def gingrichLocalOp (j : Fin 3) (A : Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ :=
  let factors := Function.update (fun _ : Fin 3 => (1 : Matrix (Fin 2) (Fin 2) ℂ)) j A
  Matrix.of fun x y => ∏ i, factors i (x i) (y i)

/-- The inequality of Eq. (5) for the proposed monotone and each of A, B, C. -/
def wishpool_target_prop : Prop :=
  ∀ ψ : (Fin 3 → Fin 2) → ℂ, ∑ w, ‖ψ w‖ ^ 2 = 1 →
    ∀ (j : Fin 3) (n : ℕ) (K : Fin n → Matrix (Fin 2) (Fin 2) ℂ),
      ∑ k, (K k)ᴴ * K k = 1 →
      (∑ k,
        let v := gingrichLocalOp j (K k) *ᵥ ψ
        let p := ∑ w, ‖v w‖ ^ 2
        if p = 0 then 0 else p * (gingrichSigmaABC (((Real.sqrt p)⁻¹ : ℂ) • v)).re) ≤
      (gingrichSigmaABC ψ).re
