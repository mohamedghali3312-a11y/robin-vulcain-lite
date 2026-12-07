# RobinVulcainLite — Minimalist C99 + Lean 4 Self-Certifying Synthesis

[![C99 + Lean 4 CI](https://github.com)](https://github.com)
[![ORCID](https://shields.io)](https://orcid.org)

**A compact (< 250 lines), dependency-free, human-readable reference architecture** synthesizing the core strengths of:
* **[VULCAIN v6.4](https://github.com):** Dependency-free C99 modular Proth/Montgomery arithmetic and IEEE-754 hardware-directed interval bounds (`<fenv.h>`).
* **[RobinPure v2.0](https://doi.org):** Structural convexity reduction across colossal abundant intervals and automated C99-to-Lean 4 rational certificate generation.
* **Lean 4 / Mathlib (`0 sorryAx`):** Machine-checked logical certainty without massive, unreadable proof scripts.

---

## Architecture (< 10 Minutes Human Audit)

| File | Role | Lines |
| :--- | :--- | :--- |
| `fast_certifier.c` | Standalone C99 kernel computing VULCAIN modular signatures and IEEE-754 interval bounds (`FE_DOWNWARD`/`FE_UPWARD`) for Guy Robin's inequality up to $N \approx 10^{4.64 \times 10^{12}}$, emitting `GeneratedCert.lean`. | ~115 |
| `CoreBridge.lean` | Human-readable Lean 4 structural predicate (`RobinIntervalCertified`) and interval-chaining theorem (`chain_certified_intervals`). | ~25 |
| `GeneratedCert.lean` *(auto-generated)* | Exact rational bounds (`Rat`) verified in $< 1\,\text{s}$ by Lean 4's `norm_num` tactic (`0 sorryAx`). | ~30 |

---

## Quick Start

```bash
make
```

Or manually:
```bash
mkdir -p bin
gcc -O3 -std=c99 -frounding-math -Wall -Wextra fast_certifier.c -lm -o bin/fast_certifier
./bin/fast_certifier
lake build GeneratedCert
```

---

## Author & Related Archives
* **Mohamed Ghali** — Independent Researcher & Formal Verification Engineer (Bordeaux, France)
* **ORCID:** [0009-0006-3364-5341](https://orcid.org)
* **CERN / Zenodo Archives:** [10.5281/zenodo.24687343](https://doi.org) | [10.5281/zenodo.24731508](https://doi.org) | [10.5281/zenodo.24827339](https://doi.org)
