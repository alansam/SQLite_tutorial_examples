
SELECT
    employee_name,
    department_name
  FROM
    departments
    RIGHT JOIN employees
      ON
        employees.department_id = departments.department_id
  WHERE
    department_name IS NOT NULL
  ;

