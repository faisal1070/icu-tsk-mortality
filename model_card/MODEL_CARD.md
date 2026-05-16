# Model Card — TSK Neuro-Fuzzy ICU Mortality Surrogate

*Following Mitchell et al. (2019) "Model Cards for Model Reporting"*

---

## Model Details

| Field | Value |
|---|---|
| Model name | TSK Neuro-Fuzzy Surrogate (hand-set boundaries) |
| Model type | Takagi-Sugeno-Kang fuzzy inference system |
| Training approach | Knowledge distillation from XGBoost stacked ensemble |
| Version | 1.0 (paper submission) |
| Developer | Md Faisal Karim, University of Toledo |
| Contact | mkarim4@rockets.utoledo.edu |
| License | MIT (code); MIMIC-IV DUA (data) |
| Paper | Under review — IEEE Transactions on Fuzzy Systems |

---

## Intended Use

### Primary intended use
Decision support tool to assist ICU clinicians in identifying patients 
at elevated risk of in-hospital mortality during the first 24 hours of 
ICU admission.

### Primary intended users
ICU physicians, intensivists, and clinical decision support system 
developers in academic medical centers.

### Out-of-scope uses
- **Not for autonomous clinical decision-making** — outputs require 
  clinical interpretation
- **Not validated for pediatric populations** (MIMIC-IV covers adults)
- **Not validated outside ICU settings** (emergency department, ward)
- **Not a replacement for clinical judgment**

---

## Training Data

- **Dataset:** MIMIC-IV v3.1
- **Source:** Beth Israel Deaconess Medical Center, Boston MA
- **Period:** 2008–2019 (anchor years)
- **Population:** Adult ICU admissions (age ≥18)
- **N (training):** 52,258 ICU stays
- **Outcome:** In-hospital mortality (10.2% prevalence)
- **Features:** 20 vital sign summary statistics (mean, min, max, std) 
  over first 24 hours of ICU stay
- **Temporal split:** Train 2008–2016 / Test 2017–2019

---

## Evaluation Data

| Split | N | Period | Mortality |
|---|---|---|---|
| Stratified test | 13,065 | 2008–2019 | 10.2% |
| Temporal test | 11,888 | 2017–2019 | 10.2% |
| External (eICU-CRD) | see paper | Multi-center US | ~8.5% |

---

## Performance

### Overall
| Metric | Stratified Test | Temporal Test |
|---|---|---|
| AUC-ROC | 0.8749 | 0.8808 |
| Brier Score | 0.0585 | — |
| ICI (calibration) | 0.012 | — |

### Subgroup Performance (Stratified Test)
| Group | AUC | N |
|---|---|---|
| Age <50 | 0.865 | 2,546 |
| Age 50–64 | 0.881 | 3,942 |
| Age 65–74 | 0.879 | 2,915 |
| Age ≥75 | 0.865 | 3,662 |
| White | 0.883 | 8,865 |
| Black | 0.851 | 1,393 |
| Hispanic/Latino | 0.843 | 478 |
| Asian | 0.884 | 412 |

### vs Clinical Comparators
| Comparator | AUC | NRI vs TSK | IDI vs TSK |
|---|---|---|---|
| OASIS | 0.770 | 0.557 | 0.269 |
| SAPS-II | 0.777 | 0.540 | 0.111 |
| Logistic Reg. | 0.845 | 0.435 | 0.070 |

---

## Ethical Considerations

### Fairness
The model shows reduced performance in Black patients (AUC 0.851) 
compared to White patients (AUC 0.883) — a gap of 0.032. This disparity 
is smaller than observed for OASIS (gap 0.057) and SAPS-II (gap 0.063), 
but is not eliminated. Clinical deployment should monitor performance 
equity continuously and consider race-stratified calibration.

### Data provenance
MIMIC-IV captures a single US academic medical center (BIDMC). 
Performance may differ at community hospitals, rural facilities, or 
institutions serving different demographic populations.

### Explainability
The model produces 8 human-readable fuzzy rules. Each prediction can be 
traced to the specific rule(s) that fired and their associated 
physiological conditions. This enables clinician audit of every decision.

### Known limitations
1. Vitals-only model — does not incorporate laboratory values, 
   imaging, or medications
2. First-24-hour snapshot — does not capture trajectory over time
3. Single-center training — external validation showed performance 
   degradation (eICU AUC 0.738 vs 0.875 internal)
4. Race/ethnicity fairness gap in Black patients requires monitoring
5. Clinical notes (BERT) used in teacher model but not in TSK surrogate

---

## Caveats and Recommendations

- **Do not deploy** without prospective validation at the target institution
- **Monitor** performance quarterly if deployed, with stratification by 
  race/ethnicity, age, and admission type
- **Recalibrate** if prevalence at target site differs from 10.2%
- **Pair** with human clinical review — model output is one input among many
- **Report** any performance disparities to model developers

---

## References

Johnson, A. et al. MIMIC-IV (version 3.1). PhysioNet, 2024.  
Mitchell, M. et al. Model Cards for Model Reporting. FAccT, 2019.  
Karim, M.F. TSK Neuro-Fuzzy Surrogate for ICU Mortality. IEEE TFS, 2025 (under review).
