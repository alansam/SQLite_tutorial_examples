
SELECT
    title, author, genre, price
  FROM
    books
EXCEPT
SELECT
    title, author, genre, price
  FROM
    books
  JOIN
      orders
    ON
      books.book_id = orders.book_id
  ;

