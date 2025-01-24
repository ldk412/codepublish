-- @testpoint: oracle�﷨���ݣ�where������ʹ�ñ�����������
-- @owner: fanfada

-- �л�����oracleģʽ
set compatible_mode to oracle;
show compatible_mode;

drop table if exists distributors;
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

-- where�����в���ʹ�ñ�����������
SELECT ROWNUM rn, name FROM distributors WHERE rn<3;
SELECT ROWNUM rowno2, * FROM (SELECT ROWNUM rowno1, * FROM distributors ORDER BY id DESC) AS sub WHERE rowno2 < 2;

drop table distributors;

drop table actors;

set compatible_mode to pg;
