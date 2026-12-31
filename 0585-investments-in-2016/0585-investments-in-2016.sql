with sample as(
    select lat, lon from Insurance group by lat,lon having count(*)=1
),
tt as(
    select tiv_2015 from Insurance group by tiv_2015 having count(*)>1
)
select round(sum(i.tiv_2016),2) as tiv_2016 from Insurance i
join sample s on i.lat=s.lat and i.lon=s.lon
join tt on i.tiv_2015=tt.tiv_2015;