
INSERT INTO books (
    title,
    isbn,
    release_date
  )
  VALUES
    ('The Great Gatsby', '9780743273565', '1925-04-10')
  RETURNING id
  ;

SELECT * FROM books;

