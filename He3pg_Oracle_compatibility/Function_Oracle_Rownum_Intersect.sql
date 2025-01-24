-- @testpoint: rownum�﷨-���intersect���ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop table if exists distributors;
drop table if exists actors;
CREATE TABLE distributors (id int, name varchar(20));
CREATE TABLE actors (id int, name varchar(20));
--insert data
INSERT INTO distributors VALUES (1, 'westward');
INSERT INTO distributors VALUES (1, 'walt disney');
INSERT INTO distributors VALUES (1, 'warner bros');
INSERT INTO distributors VALUES (1, 'warren beatty');

INSERT INTO actors VALUES (1, 'woody allen');
INSERT INTO actors VALUES (1, 'warren beatty');
INSERT INTO actors VALUES (1, 'walter matthau');
INSERT INTO actors VALUES (1, 'westward');

SELECT ROWNUM, name FROM (SELECT name FROM distributors INTERSECT ALL SELECT name FROM actors ORDER BY 1) AS sub WHERE ROWNUM <= 1;
SELECT ROWNUM, name FROM (SELECT name FROM distributors INTERSECT ALL SELECT name FROM actors ORDER BY 1) AS sub WHERE ROWNUM < 3;
SELECT ROWNUM, name FROM (SELECT name FROM distributors INTERSECT ALL SELECT name FROM actors ORDER BY 1) AS sub WHERE ROWNUM < 6;
SELECT ROWNUM, name FROM (SELECT name FROM distributors WHERE ROWNUM <= 4 INTERSECT ALL SELECT name FROM actors WHERE ROWNUM <= 4 ORDER BY 1) AS sub;

drop table distributors;

drop table actors;
set compatible_mode to pg;
