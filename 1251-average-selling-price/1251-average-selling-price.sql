with sample as(
    select p.product_id as product_id, p.price, u.units from Prices p 
    left join UnitsSold u on p.product_id=u.product_id and u.purchase_date<=p.end_date and u.purchase_date>=start_date
)
select product_id, ifnull(round(sum(price*units)/sum(units),2),0) as average_price from sample group by product_id;
