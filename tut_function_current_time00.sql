
SELECT 'Function CURRENT_TIME' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. CURRENT_TIME .';

SELECT current_time;

SELECT
    'time(current_time, ''localtime'')' 'input',
    time(current_time, 'localtime') local_time;

CREATE TABLE user_activities (
    id            INTEGER PRIMARY KEY,
    username      TEXT NOT NULL,
    activity_type TEXT NOT NULL,
    started_at    TEXT DEFAULT CURRENT_TIME,
    started_on    TEXT DEFAULT CURRENT_DATE
  );

INSERT INTO
  user_activities (username, activity_type)
  VALUES
    ('admin', 'Signed in');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    *
  FROM
    user_activities;

