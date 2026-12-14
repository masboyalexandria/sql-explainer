-- Q1 (clean): category totals, top categories by total implied value
SELECT category,
       COUNT(*) AS protocol_count,
       SUM(tvl_usd) AS total_tvl,
       SUM(implied_value_usd) AS total_implied
FROM protocols
WHERE token_status = 'pre-token'
GROUP BY category
HAVING COUNT(*) >= 3
ORDER BY total_implied DESC
LIMIT 10;

-- Q2 (hurried): swap-named protocols above $5M TVL, searched case-insensitively
SELECT *
FROM protocols
WHERE LOWER(name) LIKE '%swap%'
  AND tvl_usd > '5000000'
ORDER BY implied_value_usd DESC;

-- Q3 (hurried): large protocols not on Ethereum, excluding Risk Curators
SELECT name, category, tvl_usd, implied_value_usd
FROM protocols
WHERE tvl_usd >= 100000000
  AND slug NOT IN (SELECT slug FROM protocol_chains WHERE chain = 'Ethereum')
  AND category != 'Risk Curators'
ORDER BY implied_value_usd DESC;
