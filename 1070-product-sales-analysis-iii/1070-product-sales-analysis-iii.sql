with sample as(
    select product_id, min(year) as first_year from Sales group by product_id
)
select s.product_id as product_id, s.first_year as first_year, p.quantity as quantity, p.price as price from sample s join Sales p on s.first_year=p.year and p.product_id=s.product_id;