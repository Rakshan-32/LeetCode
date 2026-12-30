with sample as(
    select p.project_id as pr, e.experience_years as ex from Project p
    join Employee e on p.employee_id=e.employee_id
)
select pr as project_id, round(avg(ex),2) as average_years from sample group by pr;
