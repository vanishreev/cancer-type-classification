# Cancer-type classification from gene expression

**Vanishree Venkatachalapathy**

A comparison of six classification pipelines for a small, high-dimensional gene-expression dataset: **144 training tumors, 16,063 probes, and 14 cancer types**. The project examines whether selecting a subset of probes improves prediction compared with using all probes.

- [View the analysis source](analysis.qmd)

## Research question

How accurately can gene-expression measurements predict a tumor's tissue of origin across 14 cancer types, and how does probe selection affect prediction compared with models using all probes?

## Approach

1. Apply the signed cube root, then standardize each tumor across all 16,063 probes.
2. Explore class imbalance and expression patterns. The descriptive PCA separately centers and scales raw readings by probe; PCA components are not classifier inputs.
3. Compare multinomial ridge, LASSO, elastic net, all-probe linear SVM, t-ranked linear SVM, and shrunken-centroid selection followed by linear SVM.
4. Use the same 5 stratified outer folds and 4 stratified inner folds for all pipelines. Tune settings by pooled inner balanced accuracy; calculate feature scores within each fitting split.
5. Refit the two leading pipelines on all training tumors and report their performance on the provided 54-tumor test split.

The two feature-selecting SVMs use the same modified class scores: one retains the top *k* probes, and the other retains probes above a tuned threshold. The SVMs use one-versus-rest classification.

## Results

These are the completed project's reported results, not a new run performed during repository preparation.

| Pipeline | Probes per outer refit | Outer-CV overall accuracy | Outer-CV balanced accuracy |
|---|---:|---:|---:|
| Multinomial ridge | 16,063 | 79.2% | 73.2% |
| Multinomial LASSO | 150–191 | 79.9% | 74.1% |
| Multinomial elastic net | 595–3,979 | 86.8% | 83.0% |
| All-probe linear SVM | 16,063 | 82.6% | 77.7% |
| t-ranked linear SVM | 500–1,000 | 86.1% | 82.1% |
| Shrunken-centroid linear SVM | 784–1,858 | 86.8% | 83.0% |

Elastic net and the shrunken-centroid SVM tied on outer-CV balanced accuracy. The SVM was preferred under the fewer-probes rule after full-training refits.

| Test-set measure | Shrunken-centroid SVM | Elastic net |
|---|---:|---:|
| Correct classifications | 44/54 | 44/54 |
| Overall accuracy | 81.5% | 81.5% |
| Balanced accuracy | 81.5% | 82.1% |
| Misclassification rate | 18.5% | 18.5% |
| Selected probes | 669 | 766 |
| Breast tumors correctly classified | 0/4 | 0/4 |

Final SVM settings: threshold **4.00**, cost **C = 0.10**. Final elastic-net settings: **alpha = 0.30**, **lambda ≈ 0.00572237**. Both models share an exact 95% binomial interval of **68.6%–90.7%** for overall test accuracy.

Fewer selected classifier probes do not mean that only those probes can be measured: preprocessing uses all 16,063 input probes. Equal overall accuracy also does not mean that the two models make the same errors.

## Project structure

```text
.
├── README.md
├── analysis.qmd
├── _quarto.yml
├── renv.lock
├── .Rprofile
├── .gitignore
├── .gitattributes
├── .renvignore
├── renv/
│   └── activate.R
├── scripts/
│   └── check-project.R
├── data/
│   ├── README.md
│   ├── checksums.sha256
│   └── raw/global-cancer-map/       # local data; excluded from Git
└── archive/                         # local history; excluded from Git
```

## Reproduce the analysis

The environment snapshot was captured with **R 4.5.2** and **Quarto 1.8.27**. Use the lockfile for package versions. Some dependencies require system libraries or build tools on other operating systems. A fresh-environment restore has not been tested during this cleanup.

1. Install [R](https://cran.r-project.org/) and [Quarto](https://quarto.org/docs/get-started/).
2. Open a terminal in the project root. If necessary, install `renv` once:

   ```sh
   Rscript --vanilla -e 'install.packages("renv", repos = "https://cloud.r-project.org")'
   ```

3. Restore the recorded R packages:

   ```sh
   Rscript --vanilla -e 'renv::restore(prompt = FALSE)'
   ```

4. Place the four original Global Cancer Map files in `data/raw/global-cancer-map/`. See [data instructions and provenance](data/README.md).
5. Check the project without fitting or scoring any models:

   ```sh
   Rscript scripts/check-project.R
   ```

6. To deliberately rerun the complete analysis, including its final test evaluation:

   ```sh
   quarto render
   ```

The render runs the tuning searches and can take substantial time. It writes `reports/analysis.html` locally. Generated reports and presentation assets are excluded from Git.

The source retains the project's model code and results checks. During folder preparation, only input paths and reproduction instructions were adapted; no models were fitted and no new test predictions were generated.

## Interpretation and limitations

Probe selection improved observed balanced accuracy for several pipelines, but results come from a small dataset and one nested-CV partition. Many cancer types have only 8 training samples and 2–6 test samples. Both finalists missed all 4 breast tumors. Age, sex, collection center, batch, and individual tumor purity were unavailable as usable sample-level covariates. A new cohort is needed to assess transportability; this project does not establish performance in patients with cancer of unknown primary.

## Data source and attribution

Ramaswamy S, et al. (2001). *Multiclass cancer diagnosis using tumor gene expression signatures*. Proceedings of the National Academy of Sciences, 98(26), 15149–15154. [Article](https://doi.org/10.1073/pnas.211566398) · [Study supplement](https://pubs.broadinstitute.org/mpr/projects/Global_Cancer_Map/PNAS_Supplementary_Information.pdf).

Raw data, rendered reports, presentations, installed libraries, saved sessions, model checkpoints, and earlier drafts are excluded from Git. Third-party data retain their original ownership; no repository-wide reuse license has been selected.
