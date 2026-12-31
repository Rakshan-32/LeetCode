select distinct class from Courses group by class having count(*)>=5;
