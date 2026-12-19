# Multivariate Analysis of a Stock Portfolio (2021–2025)

Multivariate statistics project carried out in RStudio as part of our studies at CY Tech.

**Research question:** Does taking on more risk guarantee higher daily returns, or do assets follow distinct market regimes?

## Data

The dataset was pulled from Yahoo Finance and compiled in RStudio into `data/analyse_portefeuille_2021_2025.csv`.

* **Size:** 6,275 observations (1,255 trading days per stock between 2021 and 2025) and 12 columns.
* **Portfolio (5 stocks):** `AAPL`, `MSFT`, `NVDA` (Technology, 60%), `JPM` (Finance, 20%), and `KO` (Consumer Staples, 20%).
* **Variables:** 1 date column, 4 categorical variables (`Actif`, `Secteur`, `Tendance`, `Regime_marche`), and 7 numerical variables (`Rendement`, `Volatilite`, `Beta`, `Amplitude`, `Drawdown`, `Momentum`, `Volume`).

## Tools and R Packages

* Language: R / RStudio
* Main packages: `FactoMineR`, `factoextra`, `corrplot` (along with base R functions for plotting and statistical tests).

## Methodology

1. **Univariate analysis:** checking sample balance (`table`, `barplot`) and inspecting the distribution of daily returns (`summary`, `hist`).
2. **Bivariate analysis:**
   * Numerical vs. numerical: correlations and OLS linear regressions (`cor.test`, `lm`) between risk indicators (`Beta`, `Volatilite`, `Amplitude`, `Drawdown`) and `Rendement`.
   * Categorical vs. numerical: boxplots and ANOVA (`aov`) comparing volatility across stocks.
   * Categorical vs. categorical: contingency table for `Tendance` / `Regime_marche`, Chi-square test (`chisq.test`), and Cramér's V.
3. **Principal Component Analysis (PCA):** run on the 7 standardized numerical variables (`PCA(..., scale.unit = TRUE)`), selecting components using the Kaiser criterion (`fviz_eig`) and interpreting the correlation circle (`fviz_pca_var`).
4. **Clustering (K-Means):** partitioning into K = 3 clusters (`kmeans` with `nstart = 25` and `set.seed(42)`) on scaled data, factorial projection (`fviz_cluster`), and evaluation via the silhouette score.

## Key Results

* **Return distribution:** mean close to zero (+0.09%/day) with heavy tails, ranging from -18.6% to +21.8% in a single session.
* **Risk consistency vs. return:** Beta correlates strongly with volatility (r = 0.739, p < 2.2e-16), price range (r = 0.65), and drawdown (r = -0.56). However, volatility shows no linear relationship with daily returns (r = 0.025).
* **Risk hierarchy across assets:** ANOVA confirms clear differences between stocks (F = 1428, p < 2e-16), with a median volatility of 0.48 for `NVDA` versus 0.15 for `KO`.
* **Daily noise:** even during bull regimes, 42% of trading days close down (Chi-squared = 49.36, Cramér's V = 0.063).
* **PCA:** 3 components capture 74.1% of total variance — Dim 1 (38.6%, risk intensity), Dim 2 (19.4%, performance / momentum, orthogonal to risk), and Dim 3 (volume).
* **Regimes identified via K-Means (Silhouette = 0.376):**

| Regime | Share of days | Daily return | Volatility | Avg. Beta | Dominant composition |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Cluster 2: Calm | 73.1% (n = 4,585) | +0.1% | 0.21 | 0.87 | KO (99%), JPM, MSFT, AAPL |
| Cluster 0: Rallies | 10.9% (n = 685) | +2.0% | 0.47 | 2.09 | NVDA (83% of cluster) |
| Cluster 1: Stress | 16.0% (n = 1,005) | -1.4% | 0.46 | 1.69 | NVDA and bear markets |

In short, higher risk does not guarantee higher daily returns. Risk plays out through asymmetric regimes (calm, rallies, stress), which supports diversifying between defensive stocks like Coca-Cola (`KO`) and higher-volatility drivers like Nvidia (`NVDA`).

## Repository Structure

```text
.
├── data/
│   └── analyse_portefeuille_2021_2025.csv
├── scripts/
│   └── analyse_portefeuille.R
├── outputs/
│   └── figures/
│       ├── cercle_correlations_acp.png
│       └── clustering_kmeans.png
├── presentation/
│   └── slides.pdf
├── .gitignore
└── README.md
```

## How to Run

1. Clone the repository and open the project in RStudio.
2. Install the required packages if needed:
   ```r
   install.packages(c("FactoMineR", "factoextra", "corrplot"))
   ```
3. Run the script inside `scripts/`.

## Presentation Slides

The slides used for the oral defense are available in `presentation/slides.pdf`.

---
Thibault Bouetel
