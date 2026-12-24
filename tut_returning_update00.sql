
SELECT * FROM books;

UPDATE books
  SET isbn = '0141439512'
  WHERE id = 1
  RETURNING *
  ;

SELECT * FROM books;

