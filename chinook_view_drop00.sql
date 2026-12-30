
SELECT 'DROP VIEW' AS 'Title';

CREATE VIEW v_billings (invoiceid, invoicedate, total) AS
  SELECT
    invoiceid,
    invoicedate,
    sum(unitprice * quantity)
  FROM
    invoices
    INNER JOIN invoice_items USING (invoiceid);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SELECT .';

SELECT * FROM v_billings;

DROP VIEW v_billings;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. DROP .';

DROP VIEW IF EXISTS v_xyz;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. DROP Error .';

DROP VIEW v_xyz;

