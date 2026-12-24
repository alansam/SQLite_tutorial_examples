
INSERT INTO datetime_text (d1, d2)
  VALUES
    (
      datetime('now', 'subsec'),
      datetime('now', 'localtime', 'subsec')
    )
  ;

