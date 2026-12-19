# ==============================================================================
# Project: Multivariate Analysis of a Stock Portfolio (2021-2025)
# Script 03: Principal Component Analysis (PCA) & K-Means Clustering
# Authors: Thibault Bouetel, Theo Gervaise, Carolina Gerea, Chloe Maisonneuve
# Institution: CY Tech
# ==============================================================================

library(FactoMineR)
library(factoextra)

df <- read.csv("data/analyse_portefeuille_2021_2025.csv", stringsAsFactors = TRUE)

# Select the 7 quantitative indicators
num_data <- df[, 6:12]

# 1. Principal Component Analysis (PCA)
res.pca <- PCA(num_data, scale.unit = TRUE, graph = FALSE)

cat("--- Eigenvalues & Variance Explained ---\n")
print(res.pca$eig)

# Scree plot (Kaiser criterion)
png("outputs/figures/08_pca_screeplot.png", width = 900, height = 600, res = 120)
fviz_eig(res.pca, addlabels = TRUE, ylim = c(0, 45),
         main = "PCA Scree Plot - Variance Explained by Dimension")
dev.off()

# Correlation circle (Dim 1 & Dim 2)
png("outputs/figures/09_pca_correlation_circle.png", width = 900, height = 700, res = 120)
fviz_pca_var(res.pca, col.var = "contrib",
             gradient.cols = c("#00AFBB", "#E7B800", "#FC4E07"),
             repel = TRUE,
             title = "PCA Correlation Circle (Dim 1: Risk vs. Dim 2: Performance)")
dev.off()

# Variable coordinates on first 3 dimensions
cat("\n--- Variable Coordinates (Dim 1 to Dim 3) ---\n")
print(round(res.pca$var$coord[, 1:3], 3))

# 2. K-Means Clustering (K = 3)
X_scaled <- scale(num_data)
set.seed(42)
km3 <- kmeans(X_scaled, centers = 3, nstart = 25)

df$Cluster <- as.factor(km3$cluster)

# Visualize clusters on factorial plane
png("outputs/figures/10_kmeans_clusters.png", width = 1000, height = 700, res = 120)
fviz_cluster(km3, data = X_scaled,
             geom = "point",
             ellipse.type = "convex",
             palette = c("#E74C3C", "#2ECC71", "#3498DB"),
             ggtheme = theme_minimal(),
             main = "K-Means Clustering (K = 3) - Market Regimes Projection")
dev.off()

# Cluster profiles
cat("\n--- Cluster Size ---\n")
print(table(df$Cluster))

cat("\n--- Cluster Means (Key Indicators) ---\n")
print(aggregate(cbind(Rendement, Volatilite, Beta) ~ Cluster, data = df, mean))

cat("\n--- Stock Distribution per Cluster ---\n")
print(table(df$Actif, df$Cluster))
