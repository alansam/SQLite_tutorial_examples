
SELECT
    rank,
    suit
  FROM
    ranks
    CROSS JOIN suits
    ORDER BY
      suit
  ;

