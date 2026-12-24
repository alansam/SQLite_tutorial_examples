-- search for documents that match either phrase learn
-- or text, you use the OR operator

.trace stdout --profile

SELECT * 
  FROM posts 
  WHERE posts MATCH 'learn OR text'
  ;

