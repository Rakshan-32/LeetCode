with sample as(
    select v.customer_id as cust, t.amount as amt from Visits v 
    left join Transactions t on v.visit_id=t.visit_id
) 
select cust as customer_id, count(case when amt is null then 1 end) as count_no_trans from sample group by cust having count_no_trans>0 order by count_no_trans asc, customer_id asc;