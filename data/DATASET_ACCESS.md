# Dataset Access Instructions

## MIMIC-IV v3.1

This project uses MIMIC-IV v3.1, a restricted-access clinical database.
**We cannot share the data.** You must obtain access independently.

### Step-by-step access

1. **Create a PhysioNet account**  
   https://physionet.org/register/

2. **Complete CITI training**  
   - Course: "Data or Specimens Only Research"  
   - Takes approximately 2–3 hours  
   - Certificate required for PhysioNet credentialing

3. **Apply for credentialed access**  
   https://physionet.org/settings/credentialing/  
   Upload your CITI completion certificate.  
   Approval typically takes 1–3 business days.

4. **Sign the data use agreement**  
   https://physionet.org/content/mimiciv/3.1/  
   Click "Request Access" and sign the DUA.

5. **Download the data**  
   ```bash
   # Using wget (after credentialing)
   wget -r -N -c -np \
     --user YOUR_PHYSIONET_USERNAME \
     --ask-password \
     https://physionet.org/files/mimiciv/3.1/
   ```

   Or use the PhysioNet CLI:
   ```bash
   pip install physionet-client
   pn get mimiciv/3.1
   ```

### Expected directory structure

```
mimic-iv-3.1/
├── hosp/
│   ├── admissions.csv.gz
│   ├── patients.csv.gz
│   ├── labevents.csv.gz
│   ├── diagnoses_icd.csv.gz
│   └── ...
└── icu/
    ├── icustays.csv.gz
    ├── chartevents.csv.gz
    ├── inputevents.csv.gz
    └── ...
```

### MIMIC-IV-Note (for BERT embeddings)

Clinical notes are in a separate module:
https://physionet.org/content/mimic-iv-note/2.2/

Same credentialing process applies.

---

## eICU-CRD (External Validation Only)

Used for external validation experiments only (Section 4.5 of paper).

Access: https://physionet.org/content/eicu-crd/2.0/  
Same PhysioNet credentialing process applies.

---

## Data Sizes (approximate)

| File | Size |
|---|---|
| chartevents.csv.gz | ~35 GB |
| labevents.csv.gz | ~10 GB |
| All other MIMIC-IV files | ~5 GB |
| MIMIC-IV-Note | ~4 GB |
| eICU-CRD | ~2 GB |

Ensure you have at least **60 GB** free disk space before downloading.

---

## Questions

If you encounter access issues, contact PhysioNet support:
support@physionet.org
