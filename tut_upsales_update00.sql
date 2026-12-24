
SELECT * FROM sales_employees;

SELECT * FROM sales_performances;

UPDATE sales_employees AS e
  SET
    salary = CASE s.score
      WHEN 1 THEN salary * 1.02 --  2% increase for score 1
      WHEN 2 THEN salary * 1.04 --  4% increase for score 2
      WHEN 3 THEN salary * 1.06 --  6% increase for score 3
      WHEN 4 THEN salary * 1.08 --  8% increase for score 4
      WHEN 5 THEN salary * 1.10 -- 10% increase for score 5
    END
  FROM
    sales_performances AS s
  WHERE
    e.id = s.sales_employee_id
  ;

SELECT * FROM sales_employees;

SELECT * FROM sales_performances;

