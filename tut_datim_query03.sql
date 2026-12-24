-- Examples from SQLite documentation
-- @see https://sqlite.org/lang_datefunc.html

-- Compute the current date.
SELECT date() ,
      'current date';

-- Compute the last day of the current month.
SELECT date('now', 'end of month') ,
      'last day of the current month';

-- Compute the date and time given a unix timestamp 1092941466.
SELECT datetime(1092941466, 'unixepoch') ,
      'unix timestamp 109294146';
SELECT datetime(1092941466, 'auto')      ,
      'unix timestamp 109294146'; -- Does not work for early 1970!

--Compute the date and time given a unix timestamp 1092941466, and compensate for your local timezone.
SELECT datetime(1092941466, 'unixepoch', 'localtime') ,
      'unix timestamp 1092941466';

-- Compute the current unix timestamp.
SELECT unixepoch()    ,
      'current unix timestamp';
SELECT strftime('%s') ,
      'current unix timestamp';

-- Compute the number of days since the signing of the US Declaration of Independence.
SELECT julianday('now') - julianday('1776-07-04') ,
      'days since the signing of the US Declaration of Independenc';

-- Compute the number of seconds since a particular moment in 2004:
SELECT unixepoch() - unixepoch('2004-01-01 02:34:56') ,
      'number of seconds since 2004-01-01 02:34:56';

-- Compute the date of the first Tuesday in October for the current year.
SELECT date('now', 'start of year', '+9 months', 'weekday 2') ,
      'first Tuesday in October';

-- Compute the date of the last Friday in the year 2026.
SELECT date('2026-01-01', 'end of year', 'weekday -5') ,
      'last Friday in the year 2026';

-- Compute the time since the unix epoch in seconds with millisecond precision:
SELECT (julianday('now') - 2440587.5) * 86400.0 ,
      'time since the unix epoch in second';
SELECT unixepoch('now', 'subsec')               ,
      'time since the unix epoch in second';

-- Compute how old Abraham Lincoln would be if he were still alive today:
SELECT timediff('now', '1809-02-12') ,
      'Compute how old Abraham Lincoln would be if he were still alive today';

