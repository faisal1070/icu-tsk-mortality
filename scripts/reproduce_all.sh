#!/usr/bin/env bash
# reproduce_all.sh
# Runs the full pipeline in order.
# Usage: bash scripts/reproduce_all.sh
# Expected runtime: ~45 minutes on 8-core CPU

set -euo pipefail   # exit on error, undefined var, pipe fail

echo "=============================================="
echo " ICU TSK Mortality — Full Reproduction Script"
echo "=============================================="

# ── Load environment variables ─────────────────────────────────────────────
if [ ! -f .env ]; then
    echo "ERROR: .env file not found."
    echo "Run: cp .env.example .env  then fill in your paths."
    exit 1
fi
source .env
echo "✓ Paths loaded from .env"
echo "  MIMIC_ICU_DIR  = $MIMIC_ICU_DIR"
echo "  WORK_DIR       = $WORK_DIR"

# ── Check conda environment ────────────────────────────────────────────────
if ! conda info --envs | grep -q "icu-tsk"; then
    echo "Creating conda environment..."
    conda env create -f environment.yml
fi
echo "✓ Conda environment ready"

# ── Step 1: Data preparation ───────────────────────────────────────────────
echo ""
echo "[1/8] Data preparation..."
python src/01_data_preparation.py
echo "✓ Step 1 complete"

# ── Step 2: Feature engineering ────────────────────────────────────────────
echo ""
echo "[2/8] Feature engineering (vitals + BERT embeddings)..."
python src/02_feature_engineering.py
echo "✓ Step 2 complete"

# ── Step 3: Train XGB teacher ──────────────────────────────────────────────
echo ""
echo "[3/8] Training XGB teacher model..."
python src/03_train_teacher.py
echo "✓ Step 3 complete"

# ── Step 4: Train TSK fuzzy surrogate ─────────────────────────────────────
echo ""
echo "[4/8] Training TSK neuro-fuzzy surrogate..."
python src/04_train_tsk.py
echo "✓ Step 4 complete"

# ── Step 5: Clinical scores (OASIS + SAPS-II) ─────────────────────────────
echo ""
echo "[5/8] Extracting OASIS and SAPS-II via DuckDB..."
bash scripts/download_sql.sh
python src/05_clinical_scores.py
echo "✓ Step 5 complete"

# ── Step 6: Evaluation (AUC, calibration, DeLong) ────────────────────────
echo ""
echo "[6/8] Running evaluation (DeLong, bootstrap CIs, calibration)..."
python src/06_evaluation.py
echo "✓ Step 6 complete"

# ── Step 7: Decision curve analysis ───────────────────────────────────────
echo ""
echo "[7/8] Decision curve analysis (all models, bootstrap n=1000)..."
python src/07_dca.py
echo "✓ Step 7 complete"

# ── Step 8: Subgroup analyses ──────────────────────────────────────────────
echo ""
echo "[8/8] Subgroup analyses (age, sex, race/ethnicity)..."
python src/08_subgroup_analysis.py
echo "✓ Step 8 complete"

# ── Summary ────────────────────────────────────────────────────────────────
echo ""
echo "=============================================="
echo " Reproduction complete."
echo " All figures → results/figures/"
echo " All tables  → results/tables/"
echo "=============================================="
echo ""
echo "Key output files:"
echo "  results/figures/dca_final_5curve.pdf"
echo "  results/figures/subgroup_race_auc.pdf"
echo "  results/figures/shap_summary_plot.pdf"
echo "  results/figures/calibration_plot.pdf"
echo "  results/tables/nri_idi_results.csv"
echo "  results/tables/subgroup_dca_stats.csv"
echo "  results/tables/tsk_shap_alignment.csv"
