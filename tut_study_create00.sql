
CREATE TABLE students (
    student_id    INTEGER PRIMARY KEY,
    student_name  TEXT NOT NULL
    )
  ;

CREATE TABLE courses (
    course_id   INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL
  )
  ;

CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id    INTEGER,
    course_id     INTEGER,
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(course_id)  REFERENCES courses(course_id)
  )
  ;

