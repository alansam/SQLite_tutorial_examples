
SELECT 'Function TIME' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. TIME .';

SELECT
    '2024-04-12 15:30:20' AS 'date-time',
    time('2024-04-12 15:30:20') time;

SELECT
    '10:20:30 +2 hours' AS 'time + offset',
    time('10:20:30','+2 hours') result;

SELECT
    '10:20:30 -2 hours' AS 'time - offset',
    time('10:20:30','-2 hours') result;

SELECT 
    time('now') now;

SELECT 
    time('now','localtime') local_time;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

CREATE TABLE events (
    event_id    INTEGER PRIMARY KEY,
    event_name  TEXT,
    event_time  DATETIME
  )
  ;

INSERT INTO
  events (event_name, event_time)
  VALUES
      ('Meeting',       '2024-04-12 10:00:00'),
      ('Lunch',         '2024-04-12 13:30:00'),
      ('Presentation',  '2024-04-12 15:45:00'),
      ('Dinner',        '2024-04-12 18:00:00'),
      ('Workshop',      '2024-04-12 09:00:00')
  ;

SELECT * FROM events;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT 
    * 
  FROM
    events
  WHERE
    time(event_time) > '17:00:00'
  ;

