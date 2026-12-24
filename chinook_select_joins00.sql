
SELECT
    m.firstname || ' ' || m.lastname AS 'Manager',
    e.firstname || ' ' || e.lastname AS 'Direct report' 
  FROM
    employees e
    INNER JOIN employees m ON m.employeeid = e.reportsto
  ORDER BY manager
  ;

