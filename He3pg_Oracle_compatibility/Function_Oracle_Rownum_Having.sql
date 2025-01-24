-- @testpoint: rownum�﷨-���having��������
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

SELECT id FROM distributors GROUP BY ROWNUM,id HAVING ROWNUM < 5;
SELECT ROWNUM FROM distributors GROUP BY ROWNUM HAVING ROWNUM < 5;

-- ������
SELECT id FROM distributors GROUP BY id HAVING ROWNUM < 5;

drop table distributors;

drop table actors;
set compatible_mode to pg;
