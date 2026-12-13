# Global Cancer Map inputs

Source: Ramaswamy S, et al. (2001), [Multiclass cancer diagnosis using tumor gene expression signatures](https://doi.org/10.1073/pnas.211566398). The [original study supplement](https://pubs.broadinstitute.org/mpr/projects/Global_Cancer_Map/PNAS_Supplementary_Information.pdf) describes the specimen collection, microarrays, and published splits.

Place these four original files under `data/raw/global-cancer-map/`:

| File | Role |
|---|---|
| `GCM_Training.res` | Expression measurements for 144 training tumors |
| `GCM_Training.cls` | Training cancer labels, in the paired RES sample order |
| `GCM_Test.res` | Expression measurements for 54 test tumors |
| `GCM_Test.cls` | Test labels and the published class coding |

The raw files remain available in the local project but are ignored by Git. Obtain the original files from the study's data distribution or use your separately retained copy. Do not substitute another dataset with similar filenames. `checksums.sha256` records the exact supplied inputs; the QMD verifies the same hashes before analysis.

The analysis uses the original train/test split and scores metastatic tumors by their recorded tissue of origin. The separate normal and poorly differentiated datasets are outside its scope. No test-data download, preprocessing, fitting, or scoring runs automatically when this repository is opened.
