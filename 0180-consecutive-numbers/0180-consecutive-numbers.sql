SELECT DISTINCT e1.num AS ConsecutiveNums FROM Logs e1
INNER JOIN Logs e2 ON e2.id=e1.id+1
INNER JOIN Logs e3 ON e3.id=e2.id+1 
WHERE e2.num=e1.num AND e3.num=e2.num;
