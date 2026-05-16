# TSK Neuro-Fuzzy Surrogate for ICU Mortality Prediction

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Python 3.10](https://img.shields.io/badge/python-3.10-blue.svg)](https://www.python.org/downloads/)
[![MIMIC-IV](https://img.shields.io/badge/data-MIMIC--IV%20v3.1-green)](https://physionet.org/content/mimiciv/3.1/)

> **Decision-Theoretic Validation of a Knowledge-Distilled TSK Fuzzy Surrogate 
> for ICU Mortality: Outperforming Logistic Regression and Clinical Severity 
> Scores While Preserving Interpretability**
>
> Md Faisal Karim — University of Toledo

---

## Overview

This repository contains the full reproducibility infrastructure for the 
ICU mortality prediction paper. The system trains a Takagi-Sugeno-Kang (TSK) 
neuro-fuzzy surrogate via knowledge distillation from an XGBoost teacher, 
evaluated against OASIS, SAPS-II, and logistic regression on MIMIC-IV v3.1.

**Key findings:**
- TSK AUC 0.875 vs OASIS 0.770 and SAPS-II 0.777 on stratified test set
- TSK maintains positive clinical net benefit across all threshold probabilities 
  (5%–50%) where logistic regression becomes clinically harmful at ≥13%
- TSK shows no detectable temporal drift (2008–2016 → 2017–2019, CI crosses zero)
- Race/ethnicity fairness: TSK superior in all groups; smallest gap in 
  Black patients (ΔAUC +0.040 vs OASIS) — reported transparently

---

## Repository Structure

```
icu-tsk-mortality/
├── README.md
├── LICENSE
├── environment.yml          # conda environment (pinned)
├── conda-lock.yml           # exact cross-platform lock file
├── requirements.txt         # pip fallback
├── .env.example             # data path template
│
├── data/
│   ├── DATASET_ACCESS.md    # how to obtain MIMIC-IV access
│   └── schema/
│       └── expected_columns.json
│
├── src/
│   ├── 01_data_preparation.py
│   ├── 02_feature_engineering.py
│   ├── 03_train_teacher.py
│   ├── 04_train_tsk.py
│   ├── 05_clinical_scores.py   # OASIS + SAPS-II via DuckDB
│   ├── 06_evaluation.py
│   ├── 07_dca.py
│   ├── 08_subgroup_analysis.py
│   └── utils/
│       ├── __init__.py
│       ├── tsk_model.py
│       ├── dca_utils.py
│       └── metrics.py
│
├── notebooks/
│   └── icu_mortality_pipeline.ipynb   # main analysis notebook
│
├── scripts/
│   ├── reproduce_all.sh     # one-command reproduction
│   └── download_sql.sh      # fetch MIT-LCP scoring SQLs
│
├── results/
│   ├── figures/             # all PDFs/PNGs generated
│   └── tables/              # all CSVs generated
│
└── model_card/
    └── MODEL_CARD.md
```

---

## Quick Start

### 1. Get MIMIC-IV Access
See `data/DATASET_ACCESS.md`. Requires PhysioNet credentialed access.
Approval typically takes 1–3 days.

### 2. Clone and set up environment

```bash
git clone https://github.com/YOUR_USERNAME/icu-tsk-mortality.git
cd icu-tsk-mortality

# Option A — conda (recommended)
conda env create -f environment.yml
conda activate icu-tsk

# Option B — pip
pip install -r requirements.txt
```

### 3. Configure data paths

```bash
cp .env.example .env
# Edit .env with your MIMIC-IV paths
```

### 4. Reproduce all results

```bash
bash scripts/reproduce_all.sh
```

This runs all pipeline steps in order and saves outputs to `results/`.
Expected runtime: ~45 minutes on a modern CPU (no GPU required).

---

## Computational Requirements

| Resource | Minimum | Recommended |
|---|---|---|
| RAM | 16 GB | 32 GB |
| CPU | 4 cores | 8 cores |
| Disk | 50 GB (MIMIC-IV) | 100 GB |
| GPU | Not required | Not required |
| Python | 3.10 | 3.10 |
| OS | Linux / Windows / macOS | Ubuntu 22.04 |

---

## Data Access

This project uses **MIMIC-IV v3.1** — a restricted dataset requiring:
1. CITI training completion
2. PhysioNet credentialed account
3. Data use agreement signature

See `data/DATASET_ACCESS.md` for full instructions.

**We do not and cannot share MIMIC-IV data in this repository.**
All CSVs in `results/` contain only derived statistics, never raw patient data.

---

## Key Results

| Model | Stratified AUC | Temporal AUC | Brier Score |
|---|---|---|---|
| TSK Neuro-Fuzzy | **0.8749** | **0.8808** | **0.0585** |
| Logistic Regression | 0.8475 | 0.8559 | 0.1197 |
| OASIS | 0.7704 | 0.7849 | — |
| SAPS-II | 0.7774 | 0.7771 | — |
| XGB Teacher (ceiling) | 0.9539 | 0.9645 | 0.0390 |

Full results including DCA, NRI/IDI, subgroup analyses, and 
external validation (eICU-CRD) are in `results/tables/`.

---

## Citation

If you use this code or results, please cite:

```bibtex
@article{karim2025tsk,
  title   = {Decision-Theoretic Validation of a Knowledge-Distilled TSK 
             Fuzzy Surrogate for ICU Mortality},
  author  = {Karim, Md Faisal},
  journal = {IEEE Transactions on Fuzzy Systems},
  year    = {2025},
  note    = {Under review}
}
```

---

## License

MIT License — see `LICENSE`. 
Note: MIMIC-IV data itself is governed by its own PhysioNet DUA.

---

## Contact

Md Faisal Karim  
Electrical Engineering and Computer Science  
University of Toledo  
mkarim4@rockets.utoledo.edu
