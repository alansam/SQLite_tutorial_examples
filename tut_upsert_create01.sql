
CREATE TABLE IF NOT EXISTS contacts (
    id              INTEGER PRIMARY KEY,
    name            TEXT NOT NULL,
    email           TEXT UNIQUE NOT NULL,
    phone           TEXT NOT NULL,
    effective_date  DATE NOT NULL
  )
;

INSERT INTO contacts (
    name,
    email,
    phone,
    effective_date
  )
  VALUES (
    'Jane Doe', 'jane@test.com', '(408)-111-2222', '2024-04-05'
  )
;

SELECT * FROM contacts;

