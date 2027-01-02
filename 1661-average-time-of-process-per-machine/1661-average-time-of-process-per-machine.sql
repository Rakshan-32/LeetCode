with sample as(
    select machine_id, process_id, max(case when activity_type='end' then timestamp end)-max(case when activity_type='start' then timestamp end) as dr from Activity group by machine_id, process_id
)    
select machine_id, round(avg(dr),3) as processing_time from sample group by machine_id;
