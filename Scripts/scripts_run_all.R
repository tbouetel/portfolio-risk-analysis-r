# ==============================================================================
# Master Script: Runs the entire Portfolio Analysis Pipeline
# ==============================================================================

source("scripts/01_data_preparation_and_univariate.R")
source("scripts/02_bivariate_analysis.R")
source("scripts/03_pca_and_clustering.R")
cat("\nPipeline completed successfully. All figures saved in outputs/figures/\n")
