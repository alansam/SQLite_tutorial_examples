-- @see https://www.geeksforgeeks.org/sqlite/sqlite-full-text-search/

CREATE VIRTUAL TABLE geeksforgeeks
  USING FTS5(name, score, courses)
  ;

INSERT INTO geeksforgeeks (
    name, score, courses
  )
  VALUES
    ('Vishu', 100, 'Python self paced'),
    ('Sumit',  95, 'Java self paced'),
    ('Neeraj', 90, 'Javascript'),
    ('Aayush', 85, 'Cpp'),
    ('Harsh',  80, 'Python Data Structures self paced')
  ;

  SELECT * from geeksforgeeks
  ;

