-- @testpoint: select���except�ؼ��֣��ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;
--CREATE test table
drop table if exists except_table;
drop table if exists except_table1;
CREATE TABLE except_table (a int, b int);
CREATE TABLE except_table1 (a int, b int);
--insert data
INSERT INTO except_table VALUES (3, 4);
INSERT INTO except_table VALUES (5, 4);
INSERT INTO except_table VALUES (3, 4);
INSERT INTO except_table VALUES (4, 4);
INSERT INTO except_table VALUES (6, 4);
INSERT INTO except_table VALUES (3, 4);
INSERT INTO except_table VALUES (3, 4); 
INSERT INTO except_table VALUES (3, 4);
INSERT INTO except_table1 VALUES (3, 4);

SELECT ROWNUM, * FROM (SELECT * FROM except_table EXCEPT SELECT * FROM except_table1 ORDER BY 1) AS sub WHERE ROWNUM <= 2;
SELECT ROWNUM, * FROM (SELECT * FROM except_table WHERE ROWNUM <= 3 except SELECT * FROM except_table1 WHERE ROWNUM <=2 ORDER BY 1) AS sub;

drop table except_table;

drop table except_table1;
set compatible_mode to pg;
