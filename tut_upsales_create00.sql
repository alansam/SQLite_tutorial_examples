
CREATE TABLE sales_employees (
    id      INTEGER PRIMARY KEY,
    name    TEXT NOT NULL, 
    salary  REAL NOT NULL
  )
  ;

CREATE TABLE sales_performances (
    sales_employee_id INTEGER PRIMARY KEY,
    score             INTEGER NOT NULL CHECK (score BETWEEN 1 AND 5),
    FOREIGN KEY (sales_employee_id) REFERENCES sales_employees(id)
  )
  ;

