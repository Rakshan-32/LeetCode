with sample as(
    select customer_id, count(distinct product_key) as c from Customer group by customer_id
)
select customer_id from sample where c=(select count(*) from Product);
