-- ================================================
-- SALES PROFITABILITY ANALYSIS
-- Dataset: Superstore Sales Data (9,994 rows)
-- Tool: PostgreSQL via PgAdmin
-- Author: Aryan Tandon
-- Date: March 2026
-- ================================================

-- Business Problem:
-- Despite generating high sales revenue, the company's 
-- profit margins are declining. This analysis investigates 
-- the root causes using transactional sales data.


-- ================================================
-- QUERY 1: Overall Business Health Check
-- Purpose: Understand the gap between total sales 
--          and actual profit at a company level
-- ================================================

SELECT 
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit,
    ROUND((SUM(profit)/SUM(sales)*100)::numeric, 2) AS profit_margin_pct
FROM superstore;

-- Result: Total Sales = $2,297,201 | Total Profit = $286,397
-- Finding: Only 12.47% profit margin — below healthy 
--          retail benchmark of 15-20%


-- ================================================
-- QUERY 2: Profit by Product Category
-- Purpose: Identify which category is dragging 
--          down overall profitability
-- ================================================

SELECT 
    category,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore
GROUP BY category
ORDER BY total_profit DESC;

-- Result: Technology $145K | Office Supplies $122K | Furniture $18K
-- Finding: Furniture generates $742K in sales but only 
--          $18K profit (2.4% margin vs Technology's 17.4%)
--          Furniture is the #1 problem category


-- ================================================
-- QUERY 3: Loss Making Sub-Categories
-- Purpose: Drill deeper into which specific products
--          are actively losing money
-- ================================================

SELECT 
    sub_category,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit ASC;

-- Result: Tables (-$17,725) | Bookcases (-$3,472) | Supplies (-$1,188)
-- Finding: 3 sub-categories are loss-making
--          Tables and Bookcases (both Furniture) are the 
--          root cause of Furniture's poor margin


-- ================================================
-- QUERY 4: Impact of Discounts on Profit
-- Purpose: Investigate whether aggressive discounting
--          is causing the profit losses
-- ================================================

SELECT 
    CASE 
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.2 THEN 'Low Discount'
        WHEN discount <= 0.4 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS discount_band,
    ROUND(AVG(profit)::numeric, 2) AS avg_profit
FROM superstore
GROUP BY discount_band
ORDER BY avg_profit DESC;

-- Result: No Discount $66.90 | Low $26.50 | 
--         Medium -$77.86 | High -$106.71
-- Finding: Discounts above 20% generate NEGATIVE profit
--          High discounts lose $106 per order on average
--          ROOT CAUSE CONFIRMED: Heavy discounting on 
--          Tables & Bookcases is driving the losses


-- ================================================
-- QUERY 5: Profit by Region
-- Purpose: Identify which regions are 
--          underperforming profitability wise
-- ================================================

SELECT 
    region,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;

-- Result: West $108K | East $91K | South $46K | Central $39K
-- Finding: West + East generate 70% of total profit
--          Central makes 3x less profit than West
--          Central likely has higher discounting or 
--          more Furniture sales


-- ================================================
-- SUMMARY OF FINDINGS
-- ================================================

-- 1. Overall profit margin is 12.47% — below healthy benchmark
-- 2. Furniture category has only 2.4% margin despite high sales
-- 3. Tables (-$17K) and Bookcases (-$3.4K) are loss-making
-- 4. Discounts above 20% consistently generate negative profit
-- 5. Central region significantly underperforms vs West

-- RECOMMENDATIONS:
-- 1. Cap discounts at 20% across all categories
-- 2. Review pricing strategy for Tables and Bookcases
-- 3. Investigate Central region's discounting practices
-- 4. Focus marketing budget on West region (highest ROI)