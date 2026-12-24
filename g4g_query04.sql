
.trace stdout --profile

SELECT *, bm25(geeksforgeeks, 0, 0, 1) as bm25
  FROM geeksforgeeks
  WHERE geeksforgeeks MATCH 'Python self paced'
  ;

