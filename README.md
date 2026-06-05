# stock-market-analysis-

End-to-end stock market analysis using <strong>Python · SQL · Power BI</strong> on 6,264 trading records
  across four NSE blue-chip stocks from January 2019 to December 2024.
  
## 📌 Project Highlights

| Metric | Value |
|--------|-------|
| Dataset size | 6,264 rows × 7 columns (raw) → 18 columns (enriched) |
| Stocks covered | Reliance Industries · Infosys · HDFC Bank · TCS |
| Time period | Jan 2019 – Dec 2024 (6 years) |
| SQL queries | 15 production-quality queries + 3 reusable views |
| Python charts | 8 dark-theme visualisations |
## 🗂️ Repository Structure
```
stock-market-analysis/
│
├── data/
│   ├── stock_market_dataset.csv       # Raw dataset (6,264 rows)
│   └── stock_market_enriched.csv      # Feature-engineered dataset
│
├── src/
│   └── stock_analysis.py              # Main Python analysis script
│
├── notebooks/
│   └── stock_market_analysis.ipynb    # Jupyter notebook (interactive)
│
├── sql/
│   └── queries.sql                    # 15 SQL queries + 3 views
requirements.txt
└── README.md

## 🗄️ SQL Analysis

Queries cover:

- **EDA**: Dataset overview, annual performance, monthly seasonality
- **Returns**: Top 10 best/worst days, annual return by stock
- **Risk**: Annualised volatility, Sharpe ratio, Value at Risk proxy, high-volume anomaly detection
- **Technical signals**: RSI overbought/oversold, Golden Cross / Death Cross, Bollinger Band breakouts
- **Portfolio**: Equal-weighted cumulative returns, cross-stock correlation pivot
- # 🚀 Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/YOUR_USERNAME/stock-market-analysis.git
cd stock-market-analysis
```

### 2. Install dependencies
```bash
pip install -r requirements.txt
```

### 3. Run the Python script
```bash
cd src
python stock_analysis.py
```

### 4. Launch Jupyter Notebook
```bash
jupyter notebook notebooks/stock_market_analysis.ipynb
```

### 5. Run SQL queries
Open `sql/queries.sql` in:
- **DB Browser for SQLite** (free, recommended)
- ## 🛠️ Tech Stack

| Tool | Usage |
|------|-------|
| **Python 3.10+** | Data loading, feature engineering, EDA, visualisation |
| **Pandas** | DataFrame manipulation, groupby, rolling windows |
| **NumPy** | Vectorised calculations (log returns, RSI, volatility) |
| **Matplotlib / Seaborn** | 8 custom dark-theme charts |
| **SQLite** | In-memory SQL engine via Python's `sqlite3` module |
| **Power BI Desktop** | Interactive 4-page dashboard, 7 DAX measures |
| **Jupyter** | Reproducible, shareable notebook |

## 📄 Dataset

| Column | Type | Description |
|--------|------|-------------|
| `Date` | date | Trading date |
| `Stock` | string | Company name |
| `Open` | float | Opening price (INR) |
| `High` | float | Intraday high (INR) |
| `Low` | float | Intraday low (INR) |
| `Close` | float | Closing price (INR) |
| `Volume` | int | Number of shares traded |

**Source:** Synthetic NSE-style dataset for portfolio analysis practice.

## 📝 License

This project is licensed under the **MIT License** — free to use, modify, and distribute.

- **DBeaver** with any database
- **PostgreSQL / MySQL** (minor dialect tweaks for STDEV)
