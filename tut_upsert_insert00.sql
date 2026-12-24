
INSERT INTO search_stats (
    keyword
  )
  VALUES
    ('SQLite')
    ON CONFLICT (
      keyword
    )
    DO 
      UPDATE 
        SET search_count = search_count + 1
  ;

SELECT
    id,
    keyword,
    search_count
  FROM
    search_stats
  ;

