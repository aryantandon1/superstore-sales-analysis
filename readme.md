# 🛒 Sales Profitability Optimization

## 📌 Problem Statement
Despite generating over $2.3 million in sales revenue, the company's 
profit margins are declining. This project investigates the root causes 
using 9,994 transactional sales records to identify which products, 
regions, and discount strategies are hurting profitability.

## 🎯 Objective
- Identify loss-making product categories and sub-categories
- Analyze the impact of discounts on profitability
- Find underperforming regions
- Provide actionable recommendations to improve profit margins

## 🛠️ Tools Used
| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning and preparation |
| PostgreSQL (PgAdmin) | Data analysis using SQL queries |
| Power BI | Interactive dashboard and visualization |

## 📂 Dataset
- **Source:** [Kaggle Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)
- **Size:** 9,994 rows × 21 columns
- **Domain:** Retail / E-commerce

## 🔍 Key Findings

### 1. Overall Business Health
- Total Sales: **$2,297,201**
- Total Profit: **$286,397**
- Profit Margin: **12.47%** — below healthy retail benchmark of 15-20%

### 2. Category Analysis
| Category | Sales | Profit | Margin |
|---|---|---|---|
| Technology | $836,154 | $145,455 | 17.4% ✅ |
| Office Supplies | $719,047 | $122,490 | 17.0% ✅ |
| Furniture | $741,999 | $18,451 | 2.4% 🔴 |

### 3. Loss-Making Sub-Categories
| Sub-Category | Profit |
|---|---|
| Tables | -$17,725 🔴 |
| Bookcases | -$3,472 🔴 |
| Supplies | -$1,188 🔴 |

### 4. Discount Impact on Profit
| Discount Band | Avg Profit Per Order |
|---|---|
| No Discount | $66.90 ✅ |
| Low (1-20%) | $26.50 ✅ |
| Medium (21-40%) | -$77.86 🔴 |
| High (41%+) | -$106.71 🔴 |

### 5. Regional Performance
| Region | Profit |
|---|---|
| West | $108,418 ✅ |
| East | $91,522 ✅ |
| South | $46,749 ⚠️ |
| Central | $39,706 🔴 |

## 💡 Recommendations
1. **Cap discounts at 20%** across all categories — discounts above 
   this threshold consistently generate losses
2. **Review pricing strategy** for Tables and Bookcases — these 
   sub-categories are actively losing money despite high sales volume
3. **Investigate Central region** — likely has higher discounting 
   practices contributing to low profitability
4. **Focus marketing budget on West region** — generates 3x more 
   profit than Central with highest ROI

## 📊 Dashboard Preview
![Dashboard Preview](screenshots/dashboard_preview.png)

## 🧠 Business Insight Summary
> The Superstore has a profit margin of 12.47% — below the healthy 
> retail benchmark of 15-20%. The Furniture category is the primary 
> culprit, generating $742K in sales but only $18K in profit (2.4% margin). 
> Tables (-$17,725) and Bookcases (-$3,472) are actively loss-making 
> sub-categories. Root cause analysis confirms that discounts above 20% 
> generate negative profit, losing up to $106 per order. Regionally, 
> Central underperforms significantly, making 3x less profit than West.

## 👤 Author
Aryan Tandon