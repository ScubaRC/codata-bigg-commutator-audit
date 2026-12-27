# Out-of-Sample Cross-Validation Forensics of the CODATA 2022 Big-*G* Discrepancy & Lattice-Held `MAGIA-4f-Twin`

[![Preprint DOI](https://img.shields.io/badge/Preprint%20DOI-10.5281%2Fzenodo.25665842-blue.svg)](https://doi.org/10.5281/zenodo.25665842)
[![Software DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25665344.svg)](https://doi.org/10.5281/zenodo.25665344)
[![Verify Statistical Audit & Lean 4 Proofs](https://github.com/ScubaRC/codata-bigg-commutator-audit/actions/workflows/verify.yml/badge.svg)](https://github.com/ScubaRC/codata-bigg-commutator-audit/actions/workflows/verify.yml)
[![ORCID: 0009-0003-3707-1216](https://img.shields.io/badge/ORCID-0009--0003--3707--1216-A6CE39.svg)](https://orcid.org/0009-0003-3707-1216)
[![License: MIT / CC-BY-4.0](https://img.shields.io/badge/License-MIT%20%2F%20CC--BY--4.0-blue.svg)](LICENSE)

**Author:** Timothy E. Herbin (*Scuba Research Collective — ScubaRC* · [ORCID 0009-0003-3707-1216](https://orcid.org/0009-0003-3707-1216) · `herbin.tim@gmail.com`)  
**Preprint Publication DOI (CERN / Zenodo):** [10.5281/zenodo.25665842](https://doi.org/10.5281/zenodo.25665842)  
**Software & Lean 4 Archive DOI (v1.0.0):** [10.5281/zenodo.25665344](https://doi.org/10.5281/zenodo.25665344)  
**Release Date:** December 26, 2026

Open reproducible statistical cross-validation code, primary CODATA 2022 data tables, machine-checked **Lean 4** algebraic proofs (`0 sorryAx`), 3D CAD (`.stl`) & MuJoCo physics verification assets, and manuscripts investigating the `550 ppm` discrepancy among precision determinations of Newton's gravitational constant $G$ (**Gate 1** of the **ScubaRC 4-Gate Gravity Program**).

![MAGIA-4f Engineering & Physics Master Sheet](cad/magia_4f_engineering_and_physics_sheet.png)

---

## ScubaRC 4-Gate Gravitational Elimination Program

| Program Component | Physical Scale | Primary Result | Lean 4 | Repository & Zenodo DOI |
| :--- | :--- | :--- | :--- | :--- |
| **Gate 1 (This Repo)** | `6–15 cm`, $g_\oplus$ | Exotic $G(d,a,t)$ fails `LOOCV`/`LOIO`; $^{88}\mathrm{Sr}$ `MAGIA-4f` (`2.12–6.63 ppm`) | 13 decls | [`10.5281/zenodo.25665842`](https://doi.org/10.5281/zenodo.25665842) / [`25665344`](https://doi.org/10.5281/zenodo.25665344) |
| **Gate 2: Sub-50 μm Chip** | `4.55–38.6 μm`, $g_\oplus$ | Cryogenic Iso-Casimir Bilayer (`ICBT v2`): $\|\alpha\|=1$ to `4.55 μm`, Ghost-Free $\ell_c \ge 5.55\,\mu\mathrm{m}$ | 12 thms | [`ScubaRC/iso-casimir-sub50um-twin`](https://github.com/ScubaRC/iso-casimir-sub50um-twin) · [`10.5281/zenodo.25672652`](https://doi.org/10.5281/zenodo.25672652) |
| **Gate 3: Planetary $G(t)$** | `0.2–10 mHz`, $R_\oplus$ | `1,575` station-days EarthScope: $\|\delta G/G_0\| \le 2.75\times 10^{-17}$ (`20.2×` vs *PRL* **116**, 031102) | 6 thms | [`ScubaRC/planetary-am-carrier-gravimetry`](https://github.com/ScubaRC/planetary-am-carrier-gravimetry) · [`10.5281/zenodo.25672654`](https://doi.org/10.5281/zenodo.25672654) |
| **Gate 4: Saddle & SPARC** | `0.25 m` Saddle → `149` Galaxies | Zero-param $a_0 = cH_0/2\pi$ (`0.1327 dex`; `0.1513` HI gas); `258,809 km` 3D AQUAL/QUMOND PDE (`SNR > 11,500`) | 8 thms | [`ScubaRC/cislunar-saddle-sparc-forensics`](https://github.com/ScubaRC/cislunar-saddle-sparc-forensics) · [`10.5281/zenodo.25677665`](https://doi.org/10.5281/zenodo.25677665) |
| **Two-Boundary Synthesis** | `10⁻⁶ m` → `10²¹ m` | Ghost-Free $e^{-\ell_c^2\Box}$ UV softening ($\ell_c = 18.05\text{--}18.79\,\mu\mathrm{m}$, `8.6σ–133σ` in `ICBT v2`) + `<10⁻²²` UV–IR decoupling | 8 thms | [`ScubaRC/two-boundary-gravity-synthesis`](https://github.com/ScubaRC/two-boundary-gravity-synthesis) · [`10.5281/zenodo.25700331`](https://doi.org/10.5281/zenodo.25700331) |

---

## Repository Layout

| Path | Description |
| :--- | :--- |
| [`paper/BigG_Calibration_Commutator_Metrologia.pdf`](paper/BigG_Calibration_Commutator_Metrologia.pdf) | **Focused 3-Page *Metrologia*-Style Study** (`.tex` source included): Cholesky-whitened permutation tests, Leave-One-Experiment-Out (`LOOCV`) & Leave-One-Institute-Out (`LOIO`) cross-validation of CODATA 2022 Table XXX, `UCI-14` & `HUST-18` sub-dataset materials forensics, and the lattice-held $^{88}\text{Sr}$ `MAGIA-4f-Twin` concept. |
| [`paper/TwinWorld_Gravity_and_BigG_Preprint.pdf`](paper/TwinWorld_Gravity_and_BigG_Preprint.pdf) | **Extended 7-Page Unified Preprint** (`.tex` source included): Connects the Big-$G$ calibration-commutator analysis to tabletop optomechanical symplectic clamping thresholds and 6-station Wilsonian vacuum-filter audits. |
| [`src/audit_codata2022_bigg.py`](src/audit_codata2022_bigg.py) | Self-contained GLS, `10,000`-trial Cholesky-whitened permutation, `LOOCV`, `LOIO`, and Leave-`BIPM`-Out sensitivity solver (`numpy`, `scipy`). |
| [`src/simulate_magia_4f_twin.py`](src/simulate_magia_4f_twin.py) | 3D two-ring ($2\times 4$ spheres, $C_4$ symmetry, `119.91 mm` chord clearance) Newtonian multipole & `813.4 nm` lattice-held $^{88}\text{Sr}$ resonant-echo simulator. |
| [`lean/BigGCommutatorTheorems.lean`](lean/BigGCommutatorTheorems.lean) | Standalone **Lean 4** formalization of the Two-Order Calibration Mirror Collision (`thm1`) and Cylindrical $r^4$ Outer-Skin Amplification (`thm2` + `HUST-TOS-18` witness, `0 sorryAx`). |
| [`lean/GravityTwinWorldTheorems.lean`](lean/GravityTwinWorldTheorems.lean) | Full 11-declaration **Lean 4** formalization spanning Symplectic Clamping, KTM LOCC Classical-Channel Veto, Big-$G$ Mirror Collision, $r^4$ Outer-Skin Amplification, and Inductive RG Telescoping Potentials (`0 sorryAx`). |
| [`data/codata2022_table30_g.json`](data/codata2022_table30_g.json) | Documented primary dataset of all 16 CODATA 2022 Table XXX determinations, shared-apparatus correlations, institute clusters, and `UCI-14` / `HUST-18` sub-runs. |
| [`cad/`](cad/) | Full-scale millimeter `.stl` CAD assemblies (`magia_4f_quadrupole_assembly_mm.stl` and `magia_4f_null_twin_assembly_mm.stl`), radial-axial engineering cutaway & MuJoCo $4f$ harmonic spectrum (`magia_4f_engineering_and_physics_sheet.png`), and Filament PBR 3D keyframe sheets. |

---

## One-Command Reproduction

```bash
# 1. Run CODATA 2022 GLS baseline, 10,000-trial Cholesky-whitened permutations, LOOCV, and LOIO:
uv run src/audit_codata2022_bigg.py

# 2. Run 3D two-ring C4 Newtonian signal & Lattice-Held 88Sr resonant-echo uncertainty tiers:
uv run src/simulate_magia_4f_twin.py

# 3. Kernel-verify all formal theorems in Lean 4 (verifies 0 sorryAx):
lean lean/BigGCommutatorTheorems.lean
lean lean/GravityTwinWorldTheorems.lean
```

---

## Summary of Key Findings & Honest Statistical Caveats

1. **Exotic-Physics & Geophysical Regressors Fail Out-of-Sample:** Distance-dependent Yukawa fifth forces $G(d)$, low-acceleration MOND/chameleon screening $G(a_{\mathrm{rel}})$, `5.9-yr` length-of-day sinusoids $G(t)$, and latitude $G(\cos^2\phi)$ fail both Cholesky-whitened permutation tests ($p_{\mathrm{perm}} = 0.145\text{–}0.505$) and Leave-One-Out cross-validation ($\chi^2_{\mathrm{LOOCV}} = 204.5\text{–}285.8$ vs. $215.9$ for constant $G$).
2. **Leave-One-Institute-Out (`LOIO`) Separates Overfitting from Generalizable Signal:** A 4-parameter apparatus-class model (`H5b`) explains `90.8%` of in-sample $\chi^2$ ($\chi^2_{\mathrm{in}} = 17.98/11$), but `LOIO` ($\chi^2_{\mathrm{LOIO}} = 403.09$) proves `H5b` must be treated strictly as an *exploratory post-hoc diagnostic* due to singleton (`JILA-18`) and single-institute (`BIPM-01/14`) leverage. Conversely, a parsimonious **1-parameter empirical calibration-band proxy (`H5a`)** reduces out-of-sample error at both experiment (`LOOCV: 215.86 → 94.23`, `-56.3%`) and institute (`LOIO: 213.51 → 157.85`, `-26.1%`) levels, and still explains **`37.2%` of the remaining 14-determination discrepancy when `BIPM` is excluded completely**.
3. **Materials Forensics (`UCI-14` & `HUST-18`):** At `2.7 K`, `UCI-14`'s three metal fibers span `70.4 ppm`—**`18.1×` larger** than Kuroda's `3.88 ppm` linear viscoelastic bound $1/(\pi Q)$, supporting DeSalvo's non-Hookean dislocation-avalanche mechanism. Within `HUST-18`'s `45.0 ppm` `TOS`-vs-`AAF` split, sub-run `AAF-II` (`6.674375(82) × 10⁻¹¹`) agrees within `0.97σ` of the 6-lab non-HUST zero-commutator consensus **$G_{\mathrm{C0,6}} = 6.674\,246(62) \times 10^{-11}\text{ m}^3\,\text{kg}^{-1}\,\text{s}^{-2}$** ($\chi^2 = 8.16/5,\,p = 0.148$), while `HUST-TOS-18`'s `50 nm` metallized outer skin carries `1.61%` of geometric polar inertia $J$ via $r^4$ weighting.
4. **Lattice-Held `MAGIA-4f-Twin` Architecture:** Holding dual spinless $^{88}\text{Sr}$ ($J=0, I=0$) clouds inside an `813.4 nm` magic optical lattice (`15 mm` arm split, `0 mm` free-fall drop, resonant $\pi$-echoes every `0.250 s`) inside a two-ring ($2\times 4$ spheres, $f_{\mathrm{rot}} = 0.500\text{ Hz} \implies 4f_{\mathrm{rot}} = 2.000\text{ Hz}$) rotor + mass-matched Smooth-Annulus Null Twin avoids the `1.23 m` free-fall drop bottleneck, projecting `6.63 ppm` near-term (`6 dB` realized squeezing, $C = 0.65$) and `2.12 ppm` asymptotic (`18 dB`, $C = 0.92$) uncertainty.

---

## Methods, AI-Assistance Disclosure & Primary Literature Attribution

- **AI-Assistance & Verification Disclosure:** Analytical synthesis, adversarial referee stress-testing, Python statistical/multipole simulations, 3D CAD/MuJoCo models, and Lean 4 formal proof scripts were co-developed by Timothy E. Herbin (Scuba Research Collective, ScubaRC) using AI-assisted research tooling (Google DeepMind Antigravity) and deterministically verified by `numpy`/`scipy`, MuJoCo, and the Lean 4 proof kernel (`verify.yml` runs automatically on GitHub Actions).
- **arXiv Attribution:** Primary literature references were retrieved in compliance with the [arXiv API Terms of Use](https://info.arxiv.org/help/api/index.html) (please check individual paper licenses for reuse restrictions):
  - CODATA 2022: https://arxiv.org/abs/2409.03787v1 · NIST Dark Uncertainty: https://arxiv.org/abs/1905.09551v1 · Schlamminger et al.: https://arxiv.org/abs/1505.01774v2
  - Rosi et al. `LENS-14`: https://arxiv.org/abs/1412.7954v1 · DeSalvo SOC: https://arxiv.org/abs/1409.7216v3 · Klein Low-Accel Test: https://arxiv.org/abs/1610.09181v1
  - Extended Preprint Corpus: https://arxiv.org/abs/2410.09208v4 · https://arxiv.org/abs/2009.09546v2 · https://arxiv.org/abs/1401.0946v1 · https://arxiv.org/abs/1906.08808v2 · https://arxiv.org/abs/2511.16710v2 · https://arxiv.org/abs/hep-th/0703027v1 · https://arxiv.org/abs/1309.6562v2 · https://arxiv.org/abs/hep-th/9803132v2

---

## Citation (BibTeX)

```bibtex
@misc{herbin_2026_preprint_25665842,
  author       = {Herbin, Timothy E.},
  title        = {{Out-of-Sample Cross-Validation Forensics of the CODATA 2022 Big-G Discrepancy and a Lattice-Held 88Sr Quadrupole-Rotor Concept}},
  month        = dec,
  year         = 2026,
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25665842},
  url          = {https://doi.org/10.5281/zenodo.25665842}
}

@software{herbin_2026_25665344,
  author       = {Herbin, Timothy E.},
  title        = {{Out-of-Sample Cross-Validation Forensics of the CODATA 2022 Big-G Discrepancy and a Lattice-Held 88Sr Quadrupole-Rotor Concept (Code, CAD \& Lean 4 Proofs)}},
  month        = dec,
  year         = 2026,
  publisher    = {Zenodo},
  version      = {1.0.0},
  doi          = {10.5281/zenodo.25665344},
  url          = {https://doi.org/10.5281/zenodo.25665344}
}
```
