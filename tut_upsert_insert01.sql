
SELECT * FROM contacts;

INSERT INTO
  contacts (
    name,
    email,
    phone,
    effective_date
  )
  VALUES
    (
      'Jane Smith',
      'jane@test.com',
      '(408)-111-3333',
      '2024-05-05'
    )
    ON CONFLICT (email) DO
    UPDATE
    SET
      name            = excluded.name,
      phone           = excluded.phone,
      effective_date  = excluded.effective_date
    WHERE
      excluded.effective_date > contacts.effective_date
  ;

SELECT * FROM contacts;

