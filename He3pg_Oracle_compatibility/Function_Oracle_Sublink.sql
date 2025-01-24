-- @testpoint: sublink�ؼ��֣��ɹ�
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

CREATE TABLE test_rownum(id int, testchar varchar(10));
INSERT INTO test_rownum VALUES(1, 'test1');
INSERT INTO test_rownum VALUES(2, 'test2');
INSERT INTO test_rownum VALUES(3, 'test3');
INSERT INTO test_rownum VALUES(4, 'test4');
INSERT INTO test_rownum VALUES(5, 'test5');
INSERT INTO test_rownum VALUES(6, 'test6');
INSERT INTO test_rownum VALUES(7, 'test7');
INSERT INTO test_rownum VALUES(8, 'test8');
INSERT INTO test_rownum VALUES(9, 'test9');
INSERT INTO test_rownum VALUES(10, 'test10');

EXPLAIN SELECT * FROM rownum_student WHERE id IN (SELECT id FROM test_rownum WHERE ROWNUM < 4) AND ROWNUM < 6;

EXPLAIN SELECT * FROM rownum_student WHERE id IN (SELECT id FROM test_rownum WHERE ROWNUM < 4 AND id < 7);

drop table rownum_student;

drop table test_rownum;
set compatible_mode to pg;
