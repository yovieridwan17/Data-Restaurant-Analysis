-- ESTIMASI PENJUALAN (REVENUE PROXY)
SELECT
    `Restaurant Name`,
    City,
    `Average Cost for two`,
    Votes,
    (`Average Cost for two` * Votes) AS estimated_revenue
FROM restaurant
ORDER BY estimated_revenue DESC;

-- POSISI TERHADAP RATA RATA KEUNTUNGAN PASAR
SELECT
    AVG(`Average Cost for two` * Votes) AS avg_estimated_revenue
FROM restaurant;

-- HARGA VS DEMAND (PRICE RANGE ANALYSIS)
SELECT
    `Price range`,
    COUNT(*) AS total_restaurant,
    AVG(Votes) AS avg_votes,
    AVG(`Average Cost for two`) AS avg_cost
FROM restaurant
GROUP BY `Price range`
ORDER BY avg_votes DESC;

-- VALUE FOR MONEY (RATING VS HARGA)
SELECT
    `Restaurant Name`,
    City,
    `Aggregate rating`,
    `Average Cost for two`,
    (`Aggregate rating` / `Average Cost for two`) AS value_score
FROM restaurant
ORDER BY value_score DESC;


-- IDENTIFIKASI POTENSI KERUGIAN 
SELECT
    `Restaurant Name`,
    City,
    `Average Cost for two`,
    Votes,
    `Aggregate rating`
FROM Restaurant
WHERE Votes < (SELECT AVG(Votes) FROM Restaurant)
AND `Average Cost for two` > (SELECT AVG(`Average Cost for two`) FROM Restaurant);

-- DAMPAK ONLINE DELIVERY
SELECT
    `Has Online delivery`,
    AVG(Votes) AS avg_votes,
    AVG(`Average Cost for two` * Votes) AS avg_estimated_revenue
FROM restaurant
GROUP BY `Has Online delivery`;