
SELECT 'Use VACUUM to create backup copy of DB' AS 'Title';

-- VACUUM contorling pragma:
-- PRAGMA auto_vacuum = FULL;
-- PRAGMA auto_vacuum = INCREMENTAL;
-- PRAGMA auto_vacuum = NONE;

-- use VACUUM to back-up and reoorg:
VACUUM main INTO './tut_crtab.bak.db';

