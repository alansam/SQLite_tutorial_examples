-- temporary file-backed database

ATTACH DATABASE '' AS tfile;

CREATE TABLE IF NOT EXISTS tfile.numbers (
    nr    INTEGER PRIMARY KEY,
    txt   TEXT,
    ct    REAL
  );

INSERT INTO tfile.numbers (
    txt,
    ct
  )
  VALUES
    ('ten comma one', 10.1),
    ('zero comma two-five', 0.25),  -- a quarter
    ('one two one two', 1212),      -- Scotland Yard
    ('four four seven two', 4472)   -- Flying Scotsman
  ;

SELECT
    rowid AS 'RowID',
    nr    AS 'Nr.',
    txt   AS 'Text',
    ct    AS 'Count'
  FROM tfile.numbers
  ;

.databases

.tables

