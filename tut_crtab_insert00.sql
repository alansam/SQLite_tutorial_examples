
INSERT INTO contacts (
    contact_id, first_name, last_name, email, phone
  )
  VALUES
    (1, 'Alan', 'Sampson', 'asbusiness@me.com', '310-874-6682'),
    (2, 'Alan', 'Sampson', 'alansamps@gmail.com', '424-874-6682')
    ;

INSERT INTO contact_groups (
    contact_id, group_id
  )
  VALUES
    (1, 1),
    (1, 3),
    (2, 2),
    (2, 4)
  ;

INSERT INTO groups (
    group_id, name
  )
  VALUES
    (1, 'iCloud'),
    (2, 'Gmail'),
    (3, 'Apple'),
    (4, 'Google')
  ;

