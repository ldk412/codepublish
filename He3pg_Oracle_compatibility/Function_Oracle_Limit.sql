-- @testpoint: limit�ؼ��֣��ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop table if exists rownum_student;
CREATE TABLE rownum_student(id int, stuname varchar(10) );
INSERT INTO rownum_student VALUES(1, 'stu1');
INSERT INTO rownum_student VALUES(2, 'stu2');
INSERT INTO rownum_student VALUES(3, 'stu3');
INSERT INTO rownum_student VALUES(4, 'stu4');
INSERT INTO rownum_student VALUES(5, 'stu5');
INSERT INTO rownum_student VALUES(6, 'stu6');
INSERT INTO rownum_student VALUES(7, 'stu7');
INSERT INTO rownum_student VALUES(8, 'stu8');
INSERT INTO rownum_student VALUES(9, 'stu9');
INSERT INTO rownum_student VALUES(10, 'stu10');

SELECT ROWNUM FROM rownum_student WHERE ROWNUM <= 6.5;

SELECT ROWNUM FROM rownum_student WHERE ROWNUM >= 1.5;

EXPLAIN (costs off) SELECT * FROM rownum_student WHERE ROWNUM <= 6.5;

drop table rownum_student;
set compatible_mode to pg;
