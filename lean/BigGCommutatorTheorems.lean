-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 Timothy E. Herbin / Scuba Research Collective (ScubaRC)
/-!
# Auxiliary Discrete Algebraic Check: Two-Branch Systematic Offset & Cylindrical `r⁴` Skin Fraction
Checked in **Lean 4.34.1** with `-DwarningAsError=true` and `#print axioms` on every declaration.
Accompanies the CODATA 2022 cross-validation and lattice-held 88Sr rotor design study.
-/

set_option autoImplicit false

namespace BigGCommutatorTheorems

structure TwoBranchSystematicState where
  gTrue : Int
  sysOffset : Int
  deriving DecidableEq

/-- Sign-reversal involution `(G_true, δ) ↦ (G_true, -δ)` across opposite systematic offset branches. -/
def mirrorFlip (s : TwoBranchSystematicState) : TwoBranchSystematicState :=
  { gTrue := s.gTrue, sysOffset := -s.sysOffset }

/-- Apparent 1D projected G reading under linear coupling susceptibility `kappa`. -/
def projected1DG (kappa : Int) (s : TwoBranchSystematicState) : Int :=
  s.gTrue + kappa * s.sysOffset

/-- Discrete check 1 (Symmetric Two-Branch Offset Averaging & Variance Inflation):
    (1) `mirrorFlip` is an involution (`σ(σ(s)) = s`);
    (2) Symmetric opposite-branch readings `s` and `σ(s)` sum to `2 * G_true`, while generating
        strictly positive squared dispersion `2 * kappa^2 * δ^2 > 0` whenever `kappa ≠ 0` and `δ ≠ 0`;
    (3) Zero systematic offset (`δ = 0`) recovers `G_true` identically. -/
theorem thm1_bigg_two_order_mirror_collision
    (kappa : Int) (s : TwoBranchSystematicState)
    (hk : kappa ≠ 0) (hd : s.sysOffset ≠ 0) :
    mirrorFlip (mirrorFlip s) = s ∧
    projected1DG kappa s + projected1DG kappa (mirrorFlip s) = 2 * s.gTrue ∧
    (projected1DG kappa s - s.gTrue) ^ 2 + (projected1DG kappa (mirrorFlip s) - s.gTrue) ^ 2 > 0 ∧
    projected1DG kappa { gTrue := s.gTrue, sysOffset := 0 } = s.gTrue := by
  unfold mirrorFlip projected1DG
  have hkd : kappa * s.sysOffset ≠ 0 := Int.mul_ne_zero hk hd
  have _hsq : (kappa * s.sysOffset) ^ 2 > 0 := by
    cases Int.lt_or_gt_of_ne hkd with
    | inl hneg =>
      have : (- (kappa * s.sysOffset)) * (- (kappa * s.sysOffset)) > 0 :=
        Int.mul_pos (by grind) (by grind)
      grind
    | inr hpos =>
      have : (kappa * s.sysOffset) * (kappa * s.sysOffset) > 0 :=
        Int.mul_pos hpos hpos
      grind
  refine ⟨?_, ?_, ?_, ?_⟩
  · cases s; simp
  · grind
  · grind
  · grind

/-- Discrete check 2 (Cylindrical Outer-Skin `r⁴` Polar-Moment Expansion):
    In cylindrical torsion (`J ∝ r⁴`), a surface coating of thickness `t > 0` on a core fiber
    of radius `R > 0` contributes `(R + t)⁴ - R⁴ = 4 R³ t + 6 R² t² + 4 R t³ + t⁴ > 4 R³ t`. -/
theorem thm2_cylindrical_outer_skin_r4_amplification
    (R t : Int) (hR : R > 0) (ht : t > 0) :
    (R + t) ^ 4 - R ^ 4 = 4 * R ^ 3 * t + 6 * R ^ 2 * t ^ 2 + 4 * R * t ^ 3 + t ^ 4 ∧
    (R + t) ^ 4 - R ^ 4 > 4 * R ^ 3 * t := by
  have hR2 : R ^ 2 > 0 := by
    have : R * R > 0 := Int.mul_pos hR hR
    grind
  have ht2 : t ^ 2 > 0 := by
    have : t * t > 0 := Int.mul_pos ht ht
    grind
  have _h6 : 6 * R ^ 2 * t ^ 2 > 0 :=
    Int.mul_pos (Int.mul_pos (by decide) hR2) ht2
  have _h4 : 4 * R * t ^ 3 > 0 := by
    have ht3 : t ^ 3 > 0 := by
      have : t ^ 2 * t > 0 := Int.mul_pos ht2 ht
      grind
    exact Int.mul_pos (Int.mul_pos (by decide) hR) ht3
  have _ht4 : t ^ 4 > 0 := by
    have : t ^ 2 * t ^ 2 > 0 := Int.mul_pos ht2 ht2
    grind
  constructor <;> grind

/-- Integer evaluation for `HUST-TOS-18` geometry (`R = 12,500 nm`, `t = 50 nm`). -/
theorem thm2_hust_tos_12500nm_50nm_witness :
    (12550 : Int) ^ 4 - 12500 ^ 4 = 392975006250000 ∧
    (12550 : Int) ^ 4 - 12500 ^ 4 > 4 * 12500 ^ 3 * 50 := by
  decide

end BigGCommutatorTheorems

#print axioms BigGCommutatorTheorems.thm1_bigg_two_order_mirror_collision
#print axioms BigGCommutatorTheorems.thm2_cylindrical_outer_skin_r4_amplification
#print axioms BigGCommutatorTheorems.thm2_hust_tos_12500nm_50nm_witness
