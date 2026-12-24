
INSERT INTO
  students (student_name)
  VALUES
    ('John'),
    ('Jane'),
    ('Doe'),
    ('Alice'),
    ('Bob')
  ;

INSERT INTO
  courses (course_name)
  VALUES
    ('Mathematics'),
    ('Science'),
    ('History')
  ;

INSERT INTO
  enrollments (student_id, course_id)
  VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (4, NULL),
    (NULL, 3)
  ;

