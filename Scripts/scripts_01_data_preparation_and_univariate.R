# ==============================================================================
# Project: Multivariate Analysis of a Stock Portfolio (2021-2025)
# Script 01: Data Preparation & Univariate Analysis
# Authors: Thibault Bouetel, Theo Gervaise, Carolina Gerea, Chloe Maisonneuve
# Institution: CY Tech
# ==============================================================================

# 1. Load dataset
df <- read.csv("data/analyse_portefeuille_2021_2025.csv", stringsAsFactors = TRUE)

# Basic inspection
cat("Dimensions of the dataset (rows, columns):", dim(df), "\n")
str(df)
summary(df)

# Check missing values
cat("\nMissing values per column:\n")
print(colSums(is.na(df)))

# 2. Qualitative Univariate Analysis: Portfolio Composition
cat("\nObservations per Stock (Actif):\n")
print(table(df$Actif))

cat("\nObservations per Sector (Secteur):\n")
print(prop.table(table(df$Secteur)) * 100)

# Save Sector Distribution Plot
png("outputs/figures/01_sector_distribution.png", width = 900, height = 600, res = 120)
barplot(table(df$Secteur),
        main = "Portfolio Distribution by Sector (2021-2025)",
        xlab = "Sector",
        ylab = "Number of Trading Days",
        col = c("#2C3E50", "#3498DB", "#1ABC9C"),
        border = NA)
dev.off()

# 3. Quantitative Univariate Analysis: Daily Returns
cat("\nSummary statistics for Daily Returns (%):\n")
print(summary(df$Rendement))
cat("Standard deviation:", sd(df$Rendement, na.rm = TRUE), "\n")

# Save Daily Returns Histogram
png("outputs/figures/02_returns_distribution.png", width = 900, height = 600, res = 120)
hist(df$Rendement,
     breaks = 40,
     main = "Distribution of Daily Returns (2021-2025)",
     xlab = "Daily Return",
     ylab = "Frequency",
     col = "#34495E",
     border = "white")
abline(v = mean(df$Rendement, na.rm = TRUE), col = "#E74C3C", lwd = 2, lty = 2)
legend("topright",
       legend = paste("Mean =", round(mean(df$Rendement, na.rm = TRUE), 4)),
       col = "#E74C3C", lwd = 2, lty = 2, bty = "n")
dev.off()
