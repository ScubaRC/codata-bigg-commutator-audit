/-!
# Big-G Two-Order Calibration Mirror Collision & Outer-Skin `r⁴` Theorems
Standalone machine-checked formalization in **Lean 4.34.1** (`zero sorryAx`).
Accompanies the standalone *Metrologia*-style Big-G manuscript and reproducible repository.
-/

set_option autoImplicit false

namespace BigGCommutatorTheorems

structure UpstairsMetrologyState where
  gTrue : Int
  calCommutatorGap : Int
  deriving DecidableEq

/-- Mirror involution `σ(G_true, δ) = (G_true, -δ)` flipping the signed calibration-transducer
    non-commutation coordinate across opposite systematic branches. -/
def mirrorFlip (s : UpstairsMetrologyState) : UpstairsMetrologyState :=
  { gTrue := s.gTrue, calCommutatorGap := -s.calCommutatorGap }

/-- Apparent 1D projected G reading under transducer coupling susceptibility `kappa`. -/
def projected1DG (kappa : Int) (s : UpstairsMetrologyState) : Int :=
  s.gTrue + kappa * s.calCommutatorGap

/-- Theorem 1 (Big-G Two-Order Mirror Collision & Zero-Commutator Survivor Exactness):
    (1) `mirrorFlip` is an exact involution (`σ(σ(s)) = s`);
    (2) Symmetric opposite-branch experiments `s` and `σ(s)` sum to `2 * G_true` (colliding onto
        the midpoint `G_true` in 1D), while generating strictly positive 1D "Dark Uncertainty"
        dispersion `2 * kappa^2 * δ^2 > 0` whenever `kappa ≠ 0` and `δ ≠ 0`;
    (3) Restricting to the Zero-Commutator Survivor Submanifold (`δ = 0`, Class `C0`) recovers
        `G_true` identically with zero systematic bias. -/
theorem thm1_bigg_two_order_mirror_collision
    (kappa : Int) (s : UpstairsMetrologyState)
    (hk : kappa ≠ 0) (hd : s.calCommutatorGap ≠ 0) :
    mirrorFlip (mirrorFlip s) = s ∧
    projected1DG kappa s + projected1DG kappa (mirrorFlip s) = 2 * s.gTrue ∧
    (projected1DG kappa s - s.gTrue) ^ 2 + (projected1DG kappa (mirrorFlip s) - s.gTrue) ^ 2 > 0 ∧
    projected1DG kappa { gTrue := s.gTrue, calCommutatorGap := 0 } = s.gTrue := by
  unfold mirrorFlip projected1DG
  have hkd : kappa * s.calCommutatorGap ≠ 0 := Int.mul_ne_zero hk hd
  have hsq : (kappa * s.calCommutatorGap) ^ 2 > 0 := by
    cases Int.lt_or_gt_of_ne hkd with
    | inl hneg =>
      have : (- (kappa * s.calCommutatorGap)) * (- (kappa * s.calCommutatorGap)) > 0 :=
        Int.mul_pos (by grind) (by grind)
      grind
    | inr hpos =>
      have : (kappa * s.calCommutatorGap) * (kappa * s.calCommutatorGap) > 0 :=
        Int.mul_pos hpos hpos
      grind
  refine ⟨?_, ?_, ?_, ?_⟩
  · cases s; simp
  · grind
  · grind
  · grind

/-- Theorem 2 (`HUST-TOS-18` Cylindrical Outer-Skin `4×` Torsional Polar-Moment Amplification):
    In cylindrical torsion (`J ∝ r⁴`), a surface coating of thickness `t > 0` on a core fiber
    of radius `R > 0` contributes `(R + t)⁴ - R⁴ = 4 R³ t + 6 R² t² + 4 R t³ + t⁴ > 4 R³ t`,
    proving its fractional polar moment strictly exceeds `4 * t / R` of the core. -/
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
  have h6 : 6 * R ^ 2 * t ^ 2 > 0 :=
    Int.mul_pos (Int.mul_pos (by decide) hR2) ht2
  have h4 : 4 * R * t ^ 3 > 0 := by
    have ht3 : t ^ 3 > 0 := by
      have : t ^ 2 * t > 0 := Int.mul_pos ht2 ht
      grind
    exact Int.mul_pos (Int.mul_pos (by decide) hR) ht3
  have ht4 : t ^ 4 > 0 := by
    have : t ^ 2 * t ^ 2 > 0 := Int.mul_pos ht2 ht2
    grind
  constructor <;> grind

/-- Concrete `HUST-TOS-18` witness (`R = 12,500 nm`, `t = 50 nm`), proved axiom-free by kernel reduction. -/
theorem thm2_hust_tos_12500nm_50nm_witness :
    (12550 : Int) ^ 4 - 12500 ^ 4 = 392975006250000 ∧
    (12550 : Int) ^ 4 - 12500 ^ 4 > 4 * 12500 ^ 3 * 50 := by
  decide

end BigGCommutatorTheorems

#print axioms BigGCommutatorTheorems.thm1_bigg_two_order_mirror_collision
#print axioms BigGCommutatorTheorems.thm2_cylindrical_outer_skin_r4_amplification
#print axioms BigGCommutatorTheorems.thm2_hust_tos_12500nm_50nm_witness
