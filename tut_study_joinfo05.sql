
SELECT
    student_name,
    course_name
  FROM
    students
    FULL OUTER JOIN enrollments USING (student_id)
    FULL OUTER JOIN courses     USING (course_id)
  WHERE
    student_name IS NOT NULL
  ;

