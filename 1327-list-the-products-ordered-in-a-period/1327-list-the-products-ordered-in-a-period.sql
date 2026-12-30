with sample as(
    select p.product_name as product_name, sum(o.unit) over(partition by o.product_id) as unit from Products p
    join Orders o on p.product_id=o.product_id where order_date between '2020-02-01' and '2020-02-29'
)
select product_name, unit from sample group by product_name having unit>=100;