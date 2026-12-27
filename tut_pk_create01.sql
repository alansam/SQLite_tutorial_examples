
CREATE TABLE t0 (
    id    INTEGER PRIMARY KEY,
    name  TEXT
  );

INSERT  INTO t0 (id, name)
        VALUES  (2, 'two'),
                (4, 'four'),
                (6, 'six');

SELECT rowid AS rowid, id, name
  FROM t0;

PRAGMA table_info([t0]);

CREATE TABLE t1 (
    id    BIGINT PRIMARY KEY,
    name  TEXT
  );

INSERT  INTO t1 (id, name)
        VALUES  (12, 'twelve'),
                (14, 'fourteen'),
                (16, 'sixteen');

SELECT _rowid_ AS rowid, id, name
  FROM t1;

PRAGMA table_info([t1]);

CREATE TABLE t2 (
    id    INTEGER PRIMARY KEY DESC,
    name  TEXT
  );

INSERT  INTO t2 (id, name)
        VALUES  (22, 'twentytwo'),
                (24, 'twentyfour'),
                (26, 'twentysix');

SELECT oid AS rowid, id, name
  FROM t2
  GROUP BY id;

PRAGMA table_info([t2]);

CREATE TABLE t3 (
    id    INTEGER PRIMARY KEY,
    name  TEXT
  )
  WITHOUT ROWID;

INSERT  INTO t3 (id, name)
        VALUES  (32, 'thirtytwo'),
                (34, 'thirtyfour'),
                (36, 'thirtysix');

SELECT id, name
  FROM t3
  GROUP BY id;

PRAGMA table_info([t3]);

