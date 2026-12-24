
CREATE TABLE books (
    id            INTEGER PRIMARY KEY,
    title         TEXT NOT NULL,
    isbn          TEXT NOT NULL,
    release_date  DATE
   )
  ;

INSERT INTO books (
    title,
    isbn,
    release_date
  )
  VALUES
    ('The Catcher in the Rye', '9780316769488', '1951-07-16')
  RETURNING *
  ;

SELECT * FROM books;

