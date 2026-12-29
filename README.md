# Out-of-Sample Cross-Validation of the CODATA 2022 Newtonian Constant Determinations and a Lattice-Held $^{88}\mathrm{Sr}$ Quadrupole-Rotor Design Study

[![Preprint DOI](https://img.shields.io/badge/Preprint%20DOI-10.5281%2Fzenodo.25665842-blue.svg)](https://doi.org/10.5281/zenodo.25665842)
[![Software DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25665344.svg)](https://doi.org/10.5281/zenodo.25665344)
[![Verify CODATA 2022 Cross-Validation & Rotor Simulation](https://github.com/ScubaRC/codata-bigg-commutator-audit/actions/workflows/verify.yml/badge.svg)](https://github.com/ScubaRC/codata-bigg-commutator-audit/actions/workflows/verify.yml)
[![ORCID: 0009-0003-3707-1216](https://img.shields.io/badge/ORCID-0009--0003--3707--1216-A6CE39.svg)](https://orcid.org/0009-0003-3707-1216)
[![License: MIT / CC-BY-4.0](https://img.shields.io/badge/License-MIT%20%2F%20CC--BY--4.0-blue.svg)](LICENSE)

**Author:** Timothy E. Herbin (*Scuba Research Collective — ScubaRC* · [ORCID 0009-0003-3707-1216](https://orcid.org/0009-0003-3707-1216) · `herbin.tim@gmail.com`)  
**Preprint Archive DOI (Zenodo):** [10.5281/zenodo.25665842](https://doi.org/10.5281/zenodo.25665842)  
**Software & CAD Archive DOI (`v1.0.0`):** [10.5281/zenodo.25665344](https://doi.org/10.5281/zenodo.25665344)  
**Manuscript:** [`paper/BigG_Calibration_Commutator_Metrologia.pdf`](paper/BigG_Calibration_Commutator_Metrologia.pdf) ([`.tex` source](paper/BigG_Calibration_Commutator_Metrologia.tex))

Reproducible statistical cross-validation scripts, primary CODATA 2022 Table XXX correlation data, and 3D CAD (`.stl`) / Newtonian multipole modeling examining the `550 ppm` inter-laboratory spread among precision determinations of Newton's gravitational constant $G$, paired with a magic-lattice-held $^{88}\mathrm{Sr}$ two-ring $C_4$ quadrupole-rotor design study.

![MAGIA-4f Quadrupole Rotor Design & Multipole Sheet](cad/magia_4f_engineering_and_physics_sheet.png)

## Post-v1.0.0 Provenance & Errata Notice

> [!IMPORTANT]
> **Historical Archive vs. Current `main` Clarifications:** The tagged `v1.0.0` release ([`a18f1fa9`](https://github.com/ScubaRC/codata-bigg-commutator-audit/releases/tag/v1.0.0), archived at Zenodo Software DOI [`10.5281/zenodo.25665344`](https://doi.org/10.5281/zenodo.25665344) and Preprint DOI [`10.5281/zenodo.25665842`](https://doi.org/10.5281/zenodo.25665842)) and `main` commit `805d847b` are preserved unaltered at their historical bytes. Relative to `v1.0.0`: (1) the preliminary 7-page multi-track synthesis PDF listed in the `v1.0.0` release notes was retired in `805d847b` in favor of the focused 3-page statistical cross-validation and $^{88}\mathrm{Sr}$ rotor design study ([`paper/BigG_Calibration_Commutator_Metrologia.pdf`](paper/BigG_Calibration_Commutator_Metrologia.pdf)); (2) all $^{88}\mathrm{Sr}$ lattice-held quadrupole-rotor uncertainty figures (`6.63 ppm` near-term, `2.12 ppm` asymptotic) are analytical/numerical design projections (unbuilt hardware; `15 mm` lattice arm split combined with spin/momentum squeezing remains experimentally untested); and (3) CI ([`.github/workflows/verify.yml`](.github/workflows/verify.yml)) strictly pins `Lean 4.34.1` (`0` `stable` fallbacks) with `leanchecker --fresh` and compiled environment auditing over all `3` algebraic theorems in [`lean/BigGCommutatorTheorems.lean`](lean/BigGCommutatorTheorems.lean).

---

## Repository Layout

| Path | Description |
| :--- | :--- |
| [`paper/BigG_Calibration_Commutator_Metrologia.pdf`](paper/BigG_Calibration_Commutator_Metrologia.pdf) | **3-Page *Metrologia*-Style Study** ([`.tex` source](paper/BigG_Calibration_Commutator_Metrologia.tex)): Cholesky-whitened permutation tests, Leave-One-Experiment-Out (`LOOCV`) and Leave-One-Institute-Out (`LOIO`) cross-validation of CODATA 2022 Table XXX, `UCI-14` and `HUST-18` sub-dataset suspension/coating analysis, and the lattice-held $^{88}\text{Sr}$ quadrupole-rotor design study. |
| [`src/audit_codata2022_bigg.py`](src/audit_codata2022_bigg.py) | Self-contained GLS, `10,000`-trial Cholesky-whitened permutation, `LOOCV`, `LOIO`, and Leave-`BIPM`-Out sensitivity solver (`numpy`, `scipy`). |
| [`src/simulate_magia_4f_twin.py`](src/simulate_magia_4f_twin.py) | 3D two-ring ($2\times 4$ spheres, $C_4$ symmetry, `119.91 mm` chord clearance) Newtonian multipole & `813.4 nm` lattice-held $^{88}\text{Sr}$ resonant-echo uncertainty simulator. |
| [`data/codata2022_table30_g.json`](data/codata2022_table30_g.json) | Documented primary dataset of all 16 CODATA 2022 Table XXX determinations, shared-apparatus correlations, institute clusters, and `UCI-14` / `HUST-18` sub-runs. |
| [`cad/`](cad/) | Full-scale millimeter `.stl` CAD assemblies (`magia_4f_quadrupole_assembly_mm.stl` and `magia_4f_null_twin_assembly_mm.stl`), radial-axial engineering cutaway & $4f$ harmonic spectrum (`magia_4f_engineering_and_physics_sheet.png`), and 3D keyframe sheets. |
| [`lean/BigGCommutatorTheorems.lean`](lean/BigGCommutatorTheorems.lean) | Auxiliary discrete algebraic check script verifying symmetric two-branch offset averaging and the cylindrical $(R+t)^4 - R^4 > 4 R^3 t$ outer-skin polar-moment expansion. |

---

## Reproduction

```bash
# 1. Run CODATA 2022 GLS baseline, 10,000-trial Cholesky-whitened permutations, LOOCV, and LOIO:
uv run src/audit_codata2022_bigg.py

# 2. Run 3D two-ring C4 Newtonian signal & Lattice-Held 88Sr resonant-echo uncertainty tiers:
uv run src/simulate_magia_4f_twin.py

# 3. Run auxiliary discrete algebraic check script (Lean 4.34.1):
lean -DwarningAsError=true lean/BigGCommutatorTheorems.lean
```

---

## Summary of Key Findings & Statistical Caveats

1. **Spatial, Low-Acceleration, & Geophysical Regressors Fail Out-of-Sample:** Distance-dependent Yukawa fifth forces $G(d)$, low-acceleration MOND/chameleon screening $G(a_{\mathrm{rel}})$, `5.9-yr` length-of-day sinusoids $G(t)$, and latitude $G(\cos^2\phi)$ fail both Cholesky-whitened permutation tests ($p_{\mathrm{perm}} = 0.145\text{--}0.505$) and Leave-One-Out cross-validation ($\chi^2_{\mathrm{LOOCV}} = 204.5\text{--}285.8$ vs. $215.9$ for constant $G$).
2. **Leave-One-Institute-Out (`LOIO`) Separates Overfitting from Generalizable Signal:** A 4-parameter apparatus-class model (`H5b`) explains `90.8%` of in-sample $\chi^2$ ($\chi^2_{\mathrm{in}} = 17.98/11$), but `LOIO` ($\chi^2_{\mathrm{LOIO}} = 403.09$) demonstrates that `H5b` overfits singleton (`JILA-18`) and single-institute (`BIPM-01/14`) leverage and must be treated strictly as an exploratory post-hoc decomposition. Conversely, a parsimonious **1-parameter empirical calibration-band proxy (`H5a`)** reduces out-of-sample error at both experiment (`LOOCV: 215.86 → 94.23`, `-56.3%`) and institute (`LOIO: 213.51 → 157.85`, `-26.1%`) levels, retaining **`37.2%` explanatory power across the remaining 14 determinations when `BIPM` is excluded completely**.
3. **Sub-Dataset Suspension & Coating Analysis (`UCI-14` & `HUST-18`):** At `2.7 K`, `UCI-14`'s three metal fibers span `70.4 ppm`—**`18.1×` larger** than Kuroda's `3.88 ppm` linear viscoelastic bound $1/(\pi Q)$, consistent with non-Hookean dislocation breakaway. Within `HUST-18`'s `45.0 ppm` `TOS`-vs-`AAF` split, sub-run `AAF-II` (`6.674375(82) × 10⁻¹¹`) agrees within `0.97σ` of the 6-lab non-HUST zero-twist/null/cryogenic/cold-atom consensus **$G_{\mathrm{C0,6}} = 6.674\,246(62) \times 10^{-11}\text{ m}^3\,\text{kg}^{-1}\,\text{s}^{-2}$** ($\chi^2 = 8.16/5,\,p = 0.148$), while `HUST-TOS-18`'s `50 nm` metallized outer skin carries `1.61%` of geometric polar inertia $J$ via $r^4$ weighting.
4. **Lattice-Held $^{88}\text{Sr}$ Quadrupole-Rotor Design Study:** Building on demonstrated `20 s` cavity optical-lattice holds (Xu *et al.*, *Science* **366**, 745, 2019) and miniature source-mass lattice atom-interferometer gravity measurements (Panda *et al.*, *Nature* **631**, 515, 2024), holding dual spinless $^{88}\text{Sr}$ ($J=0, I=0$) clouds inside an `813.4 nm` magic optical lattice (`15 mm` arm split, `0 mm` free-fall drop, resonant $\pi$-echoes every `0.250 s`) within a two-ring ($2\times 4$ spheres, $f_{\mathrm{rot}} = 0.500\text{ Hz} \implies 4f_{\mathrm{rot}} = 2.000\text{ Hz}$) rotor + mass-matched smooth-annulus null-control rotor avoids the `1.23 m` free-fall drop bottleneck, projecting `6.63 ppm` near-term (`6 dB` realized squeezing, $C = 0.65$) and `2.12 ppm` asymptotic (`18 dB`, $C = 0.92$) uncertainty if spin/momentum squeezing can be integrated with `15 mm` lattice arm separation.

---

## Methods & Literature Attribution

- **Verification & AI-Assistance Disclosure:** Statistical cross-validation scripts, 3D CAD/MuJoCo multipole simulations, and auxiliary algebraic check scripts were developed by Timothy E. Herbin (Scuba Research Collective, ScubaRC) with AI-assisted coding/review tooling and deterministically verified via `numpy`/`scipy` and automated GitHub Actions CI (`verify.yml`).
- **Key Literature References:**
  - CODATA 2022 (`Mohr et al. 2025`): https://arxiv.org/abs/2409.03787v1 · Big-$G$ Review (`Rothleitner & Schlamminger 2017`): *Rev. Sci. Instrum.* **88**, 111101
  - NIST Dark Uncertainty (`Merkatas et al. 2019`): https://arxiv.org/abs/1905.09551v1 · `UZur-06` (`Schlamminger et al. 2015`): https://arxiv.org/abs/1505.01774v2
  - Lattice-Held Atom-Interferometer Gravity (`Panda et al. 2024`): *Nature* **631**, 515 · `20 s` Lattice Hold (`Xu et al. 2019`): *Science* **366**, 745 · `LENS-14` (`Rosi et al. 2014`): https://arxiv.org/abs/1412.7954v1

---

## Citation (BibTeX)

```bibtex
@misc{herbin_2026_preprint_25665842,
  author       = {Herbin, Timothy E.},
  title        = {{Out-of-Sample Cross-Validation of the CODATA 2022 Newtonian Constant Determinations and a Lattice-Held 88Sr Quadrupole-Rotor Design Study}},
  month        = dec,
  year         = 2026,
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25665842},
  url          = {https://doi.org/10.5281/zenodo.25665842}
}

@software{herbin_2026_25665344,
  author       = {Herbin, Timothy E.},
  title        = {{Out-of-Sample Cross-Validation of the CODATA 2022 Newtonian Constant Determinations and a Lattice-Held 88Sr Quadrupole-Rotor Design Study (Code \& CAD Archive)}},
  month        = dec,
  year         = 2026,
  publisher    = {Zenodo},
  version      = {1.0.0},
  doi          = {10.5281/zenodo.25665344},
  url          = {https://doi.org/10.5281/zenodo.25665344}
}
```
