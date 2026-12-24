
INSERT INTO books (
    title,
    isbn,
    release_date
  ) 
  VALUES
    ('Pride and Prejudice',   '9780141439518', '1813-01-28'),
    ('The Lord of the Rings', '9780618640157', '1954-07-29')
  RETURNING *
  ;

SELECT * FROM books;

