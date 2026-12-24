
SELECT
    employee_name,
    department_name
  FROM
    departments
    RIGHT JOIN employees USING (department_id)
  ;

