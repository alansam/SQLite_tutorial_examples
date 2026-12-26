
CREATE TABLE t1(c text);

INSERT INTO t1(c) VALUES('A');
INSERT INTO t1(c) values('B');
INSERT INTO t1(c) values('C');
INSERT INTO t1(c) values('D');

SELECT rowid, c FROM t1;

DELETE FROM t1;

INSERT INTO t1(c) values('E');
INSERT INTO t1(c) values('F');
INSERT INTO t1(c) values('G');

SELECT rowid, c FROM t1;

