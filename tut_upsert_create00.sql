
CREATE TABLE search_stats (
    id            INTEGER PRIMARY KEY,
    keyword       TEXT UNIQUE NOT NULL,
    search_count  INTEGER NOT NULL DEFAULT 1   
  )
  ;

INSERT INTO search_stats (
    keyword
  )
  VALUES
    ('SQLite')
  ;

SELECT
    id,
    keyword,
    search_count
  FROM
    search_stats
  ;

