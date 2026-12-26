
SELECT
    c.contact_id  AS 'CID',
    g.group_id    AS 'GID',
    c.first_name  AS 'First Nm',
    c.last_name   AS 'Last Nm',
    c.email       AS 'eMail',
    c.phone       AS 'Phone',
    g.name        AS 'Grp.'
  FROM contacts         AS c
    JOIN contact_groups AS cg
      ON c.contact_id = cg.contact_id
    JOIN groups         AS g
      ON cg.group_id  = g.group_id
  ORDER BY
    c.contact_id, g.group_id
  ;

