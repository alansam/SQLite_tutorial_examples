
UPDATE books
  SET title = UPPER(title)
  RETURNING *
  ;

