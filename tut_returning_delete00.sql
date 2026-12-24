
SELECT * FROM books;

DELETE
  FROM
    books
  WHERE
    id = 1
  RETURNING *
;

SELECT * FROM books;

