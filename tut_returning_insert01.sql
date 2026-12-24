
SELECT * FROM books;

INSERT INTO books (
    title,
    isbn,
    release_date
  )
  VALUES
    ('The Great Gatsby', '9780743273565', '1925-04-10')
  RETURNING 
     id AS book_id, 
     strftime('%Y', release_date) AS year
  ;

