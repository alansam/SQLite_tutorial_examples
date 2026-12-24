-- Boolean operators (NOT, OR, AND, etc.):
-- to get the documents that match the learn phrase but
-- don’t match the FTS5 phrase, you use the NOT operator

.trace stdout --profile

SELECT * 
  FROM posts 
  WHERE posts MATCH 'learn NOT text'
  ;

