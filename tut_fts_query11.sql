-- Built-in auxiliary functions:
-- SQLite provides three built-in auxiliary functions
-- that can be used within full-text queries
-- * The bm25() returns a value that represents the accuracy
--   of the current match; the lower value means a better match.
-- * The highlight() auxiliary function returns a copy of the
--   text with search terms surrounded by a specified markup
--   e.g.,<b>search term </b>
-- * The snippet() selects a short fragment of text to maximize
--   the number of search terms it contains.
-- the following query uses the highlight() function to decorate
-- the search terms using the <b>tag</b>

.trace stdout --profile

SELECT
    highlight(posts, 0, '<b>', '</b>') title, 
    highlight(posts, 1, '<b>', '</b>') body
  FROM posts 
  WHERE posts MATCH 'SQLite'
  ORDER BY rank
  ;

