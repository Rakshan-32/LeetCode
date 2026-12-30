with sample as(
    select count(*) as c from Users
)
select contest_id, round(count(user_id)/s.c*100,2) as percentage from Register
cross join sample s group by contest_id order by percentage desc, contest_id asc;
