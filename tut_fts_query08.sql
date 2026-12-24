-- To find the documents that match both SQLite and
-- searching, you use the AND operator

.trace stdout --profile

SELECT * 
  FROM posts 
  WHERE posts MATCH 'sqlite AND searching'
  ;

