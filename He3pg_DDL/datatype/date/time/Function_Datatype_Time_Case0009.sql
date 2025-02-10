-- @owner chenyingrui
-- @testpoint: 结合where条件语句

DROP TABLE IF EXISTS test_time09;
CREATE TABLE test_time09 (A INT,B time);
INSERT INTO test_time09 VALUES (1,'11:22:33.456');
INSERT INTO test_time09 VALUES (2,'23:45:56.789');
SELECT A,B FROM test_time09 where B = '11:22:33.456' order by A;
drop table test_time09;