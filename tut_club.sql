
CREATE TABLE members ( 
    member_id INTEGER PRIMARY KEY,
    name      TEXT    NOT NULL
  )
  ;

CREATE TABLE dates (
    id        INTEGER PRIMARY KEY AUTOINCREMENT,
    member_id INTEGER,
    date      TEXT,
    FOREIGN KEY(member_id) 
      REFERENCES members(member_id) ON DELETE CASCADE
  )
  ;

INSERT INTO members
    (member_id, name)
  VALUES
    (1200, 'Alan'),
    (1000, 'Robin')
  ;

INSERT INTO dates
    (date, member_id) 
  VALUES 
    ('1950-09-28',  1000),
    ('1954-02-08',  1200),
    ('2026-12-10',  NULL)
  ;

