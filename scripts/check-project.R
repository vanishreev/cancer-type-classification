# Check setup and syntax without reading tumor measurements or fitting models.
if (!file.exists("analysis.qmd") || !file.exists("_quarto.yml")) {
  stop("Run this script from the project root.")
}
required <- c("e1071", "glmnet", "flextable", "ggplot2", "knitr",
              "here", "digest", "scales", "rmarkdown")
missing <- required[!vapply(required, requireNamespace, logical(1L), quietly = TRUE)]
if (length(missing)) stop("Restore renv.lock first. Missing: ", paste(missing, collapse = ", "))

# Confirm that all four files are available without reading their contents.
inputs <- file.path("data", "raw", "global-cancer-map",
                    c("GCM_Training.res", "GCM_Training.cls", "GCM_Test.res", "GCM_Test.cls"))
if (!all(file.exists(inputs))) {
  stop("Missing data files. See data/README.md: ", paste(inputs[!file.exists(inputs)], collapse = ", "))
}

# Parse the R chunks without evaluating any of their expressions.
lines <- readLines("analysis.qmd", warn = FALSE)
inside <- FALSE
code <- character()
chunks <- 0L
for (line in lines) {
  if (grepl("^```\\{r\\}", line)) {
    if (inside) stop("Unexpected nested R chunk.")
    inside <- TRUE
    chunks <- chunks + 1L
  } else if (inside && grepl("^```[[:space:]]*$", line)) {
    inside <- FALSE
    code <- c(code, "")
  } else if (inside) {
    code <- c(code, line)
  }
}
if (inside) stop("Unclosed R chunk.")
invisible(parse(text = code))
cat("Setup check passed:", chunks, "R chunks parsed; four input paths exist.\n")
cat("No expression files were read and no model fitting or prediction was performed.\n")
