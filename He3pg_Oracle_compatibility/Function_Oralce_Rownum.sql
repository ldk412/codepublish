-- @testpoint: rownum�ؼ��֣��ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop table if exists rownum_table;
CREATE TABLE rownum_table (name varchar(20), age int, address varchar(20));

INSERT INTO rownum_table VALUES ('leon', 23, 'xian');
INSERT INTO rownum_table VALUES ('james', 24, 'bejing');
INSERT INTO rownum_table VALUES ('jack', 35, 'xian');
INSERT INTO rownum_table VALUES ('mary', 42, 'chengdu');
INSERT INTO rownum_table VALUES ('perl', 35, 'shengzhen');
INSERT INTO rownum_table VALUES ('rose', 64, 'xian');
INSERT INTO rownum_table VALUES ('under', 57, 'xianyang');
INSERT INTO rownum_table VALUES ('taker', 81, 'shanghai');
INSERT INTO rownum_table VALUES ('frank', 19, 'luoyang');
INSERT INTO rownum_table VALUES ('angel', 100, 'xian');

SELECT * FROM rownum_table WHERE ROWNUM < 5;
SELECT ROWNUM, * FROM rownum_table WHERE ROWNUM < 1;
SELECT ROWNUM, * FROM rownum_table WHERE ROWNUM <= 1;
SELECT ROWNUM, * FROM rownum_table WHERE ROWNUM <= 10;
SELECT ROWNUM, * FROM rownum_table WHERE 1 > ROWNUM;
SELECT ROWNUM, * FROM rownum_table WHERE 1 >= ROWNUM;
SELECT ROWNUM, * FROM rownum_table WHERE 10 >= ROWNUM;
SELECT ROWNUM, * FROM rownum_table WHERE 4 <= ROWNUM;
SELECT ROWNUM, * FROM rownum_table WHERE address = 'xian';
SELECT ROWNUM, * FROM rownum_table WHERE address = 'xian' AND ROWNUM < 4;
SELECT ROWNUM, name, address, age FROM rownum_table WHERE address = 'xian' OR ROWNUM < 8;

drop table rownum_table;
set compatible_mode to pg;
