
SELECT 'Expression-based INDEX' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    customerid,
    company
  FROM
    customers
  WHERE
    length(company) > 10
  ORDER BY
    length(company) DESC;

EXPLAIN QUERY PLAN
  SELECT
    customerid,
    company
  FROM
    customers
  WHERE
    length(company) > 10
  ORDER BY
    length(company) DESC;

PRAGMA index_list('customers');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

DROP INDEX IF EXISTS customers_length_company;

CREATE INDEX IF NOT EXISTS customers_length_company 
  ON customers (LENGTH(company));

SELECT
    customerid,
    company
  FROM
    customers
  WHERE
    length(company) > 10
  ORDER BY
    length(company) DESC;

EXPLAIN QUERY PLAN
  SELECT
    customerid,
    company
  FROM
    customers
  WHERE
    length(company) > 10
  ORDER BY
    length(company) DESC;

PRAGMA index_list('customers');

PRAGMA index_info('customers_length_company');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

DROP INDEX IF EXISTS invoice_line_amount;

CREATE INDEX IF NOT EXISTS invoice_line_amount 
  ON invoice_items (unitprice * quantity);

SELECT
    invoicelineid,
    invoiceid,
    unitprice * quantity
  FROM
    invoice_items
  WHERE
    quantity * unitprice > 10;

EXPLAIN QUERY PLAN
  SELECT
    invoicelineid,
    invoiceid,
    unitprice * quantity
  FROM
    invoice_items
  WHERE
    quantity * unitprice > 10;

PRAGMA index_list('invoice_items');

PRAGMA index_info('invoice_line_amount');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

DROP INDEX IF EXISTS invoice_line_amount;

CREATE INDEX IF NOT EXISTS invoice_line_amount 
  ON invoice_items (unitprice * quantity);

SELECT
    invoicelineid,
    invoiceid,
    unitprice * quantity
  FROM
    invoice_items
  WHERE
    unitprice * quantity > 10;

EXPLAIN QUERY PLAN
  SELECT
    invoicelineid,
    invoiceid,
    unitprice * quantity
  FROM
    invoice_items
  WHERE
    unitprice * quantity > 10;

PRAGMA index_list('invoice_items');

PRAGMA index_info('invoice_line_amount');

