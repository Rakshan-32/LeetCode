WITH sample AS(
    SELECT customer_number,
    ROW_NUMBER() OVER(PARTITION BY customer_number) AS rnk FROM Orders
)
SELECT customer_number FROM sample WHERE rnk=(SELECT MAX(rnk) FROM sample);