USE superstore_db;

-- 1. What are the overall sales, profit, order count, and profit margin?
SELECT
    ROUND(SUM(sales), 0) AS total_sales,
    ROUND(SUM(profit), 0) AS total_profit,
    COUNT(DISTINCT order_id) AS total_unique_orders,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM orders;

-- 2. How did sales, profit, and unique orders change by year?
SELECT
    YEAR(order_date) AS order_year,
    ROUND(SUM(sales), 0) AS total_sales,
    ROUND(SUM(profit), 0) AS total_profit,
    COUNT(DISTINCT order_id) AS unique_orders
FROM orders
WHERE order_date BETWEEN '2011-01-01' AND '2014-12-31'
GROUP BY YEAR(order_date)
ORDER BY order_year;

-- 3. Which product categories bring in sales and profit?
SELECT
    category,
    ROUND(SUM(sales), 0) AS total_sales,
    ROUND(SUM(profit), 0) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY category
ORDER BY total_sales DESC;

-- 4. Compare sub-categories from most profitable to least profitable.
-- Tables and Bookcases appear near the bottom because they lose money.
SELECT
    sub_category,
    ROUND(SUM(sales), 0) AS total_sales,
    ROUND(SUM(profit), 0) AS total_profit
FROM orders
GROUP BY sub_category
ORDER BY total_profit DESC;

-- 5. How do sales and profit compare across the four regions?
SELECT
    region,
    ROUND(SUM(sales), 0) AS total_sales,
    ROUND(SUM(profit), 0) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- 6. Which five states earn the most profit?
SELECT
    state,
    ROUND(SUM(sales), 0) AS total_sales,
    ROUND(SUM(profit), 0) AS total_profit
FROM orders
GROUP BY state
HAVING SUM(profit) > 0
ORDER BY total_profit DESC
LIMIT 5;

-- 7. Which five states lose the most, and what is their average discount?
SELECT
    state,
    ROUND(SUM(sales), 0) AS total_sales,
    ROUND(SUM(profit), 0) AS total_profit,
    ROUND(AVG(discount) * 100, 2) AS average_discount_pct
FROM orders
GROUP BY state
HAVING SUM(profit) < 0
ORDER BY total_profit ASC
LIMIT 5;

-- 8. How do discount levels relate to sales and profit?
SELECT
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.20 THEN 'Moderate Discount (1-20%)'
        ELSE 'High Discount (>20%)'
    END AS discount_tier,
    COUNT(*) AS order_lines,
    ROUND(SUM(sales), 0) AS total_sales,
    ROUND(SUM(profit), 0) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY discount_tier
ORDER BY total_sales DESC;

-- 9. What is the average shipping time for each ship mode?
SELECT
    ship_mode,
    ROUND(AVG(DATEDIFF(ship_date, order_date)), 1) AS average_shipping_days
FROM orders
GROUP BY ship_mode
ORDER BY average_shipping_days;

-- 10. Which order lines have sales above the average line value?
-- An order can contain multiple lines, so order_id may appear more than once.
SELECT
    row_id,
    order_id,
    order_date,
    state,
    category,
    sales,
    profit
FROM orders
WHERE sales > (SELECT AVG(sales) FROM orders)
ORDER BY sales DESC
LIMIT 20;

-- 11. How many order lines are profitable vs loss-making in each category? (Conditional Aggregation)
SELECT
    category,
    COUNT(*) AS total_order_lines,
    SUM(CASE WHEN profit > 0 THEN 1 ELSE 0 END) AS profitable_lines,
    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) AS loss_making_lines,
    ROUND(SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS loss_line_pct
FROM orders
GROUP BY category
ORDER BY loss_line_pct DESC;

-- 12. Top 10 high-value customers from 2013 who did not return in 2014 (Subquery with NOT IN)
SELECT
    customer_id,
    customer_name,
    segment,
    ROUND(SUM(sales), 0) AS sales_in_2013
FROM orders
WHERE YEAR(order_date) = 2013
  AND customer_id NOT IN (
      SELECT DISTINCT customer_id
      FROM orders
      WHERE YEAR(order_date) = 2014
  )
GROUP BY customer_id, customer_name, segment
ORDER BY sales_in_2013 DESC
LIMIT 10;