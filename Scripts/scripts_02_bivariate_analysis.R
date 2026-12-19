# ==============================================================================
# Project: Multivariate Analysis of a Stock Portfolio (2021-2025)
# Script 02: Bivariate Analysis (Quanti-Quanti, Quali-Quanti, Quali-Quali)
# Authors: Thibault Bouetel, Theo Gervaise, Carolina Gerea, Chloe Maisonneuve
# Institution: CY Tech
# ==============================================================================

library(corrplot)

df <- read.csv("data/analyse_portefeuille_2021_2025.csv", stringsAsFactors = TRUE)

# 1. Quantitative vs Quantitative: Risk Consistency & Return Paradox
cat("--- Correlation Test: Beta vs Volatility ---\n")
print(cor.test(df$Beta, df$Volatilite))

png("outputs/figures/03_beta_vs_volatility.png", width = 900, height = 600, res = 120)
plot(df$Beta, df$Volatilite,
     main = "Risk Structure: Volatility vs. Beta",
     xlab = "Beta",
     ylab = "Volatility",
     pch = 16, col = rgb(0.17, 0.24, 0.31, 0.3))
abline(lm(Volatilite ~ Beta, data = df), col = "#E74C3C", lwd = 2.5)
legend("topleft", legend = "r = 0.739, p < 2.2e-16", bty = "n", text.col = "#E74C3C")
dev.off()

cat("\n--- Correlation Test: Volatility vs Daily Return ---\n")
print(cor.test(df$Volatilite, df$Rendement))

png("outputs/figures/04_volatility_vs_return.png", width = 900, height = 600, res = 120)
plot(df$Volatilite, df$Rendement,
     main = "Daily Return vs. Volatility (No Linear Link)",
     xlab = "Volatility",
     ylab = "Daily Return",
     pch = 16, col = rgb(0.17, 0.24, 0.31, 0.3))
abline(lm(Rendement ~ Volatilite, data = df), col = "#E74C3C", lwd = 2.5)
legend("topleft", legend = "r = 0.025 (flat slope)", bty = "n", text.col = "#E74C3C")
dev.off()

# Correlation Matrix
num_vars <- df[, c("Rendement", "Volatilite", "Beta", "Amplitude", "Drawdown", "Momentum", "Volume")]
cor_matrix <- cor(num_vars, use = "complete.obs")

png("outputs/figures/05_correlation_matrix.png", width = 900, height = 800, res = 120)
corrplot(cor_matrix, method = "color", type = "upper",
         addCoef.col = "black", tl.col = "black", tl.srt = 45,
         title = "Correlation Matrix of Quantitative Indicators",
         mar = c(0, 0, 2, 0))
dev.off()

# 2. Qualitative vs Quantitative: Volatility by Stock (ANOVA)
cat("\n--- ANOVA: Volatility ~ Actif ---\n")
anova_model <- aov(Volatilite ~ Actif, data = df)
print(summary(anova_model))

png("outputs/figures/06_volatility_by_stock_boxplot.png", width = 900, height = 600, res = 120)
boxplot(Volatilite ~ Actif, data = df,
        main = "Volatility Distribution by Stock (ANOVA F = 1428, p < 2e-16)",
        xlab = "Stock Ticker",
        ylab = "Volatility",
        col = c("#3498DB", "#2ECC71", "#9B59B6", "#34495E", "#E74C3C"))
dev.off()

# 3. Qualitative vs Qualitative: Daily Trend vs Market Regime (Chi-Squared)
cat("\n--- Chi-Squared Test: Tendance vs Regime_marche ---\n")
tab <- table(df$Tendance, df$Regime_marche)
print(tab)
print(chisq.test(tab))

png("outputs/figures/07_trend_by_regime.png", width = 900, height = 600, res = 120)
barplot(prop.table(tab, 2),
        beside = TRUE,
        legend = TRUE,
        main = "Daily Trend Proportions by Market Regime",
        xlab = "Market Regime",
        ylab = "Proportion of Trading Days",
        col = c("#E74C3C", "#2ECC71"))
dev.off()
