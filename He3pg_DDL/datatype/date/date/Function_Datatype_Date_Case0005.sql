-- @owner chenyingrui
-- @testpoint: 结合where条件

DROP TABLE IF EXISTS test_date05;
CREATE TABLE test_date05 (A INT,B DATE);
INSERT INTO test_date05 VALUES (1,DATE '2018-09-16');
INSERT INTO test_date05 VALUES (2,DATE '2018-09-17');
SELECT A,B FROM test_date05 where B = DATE '2018-09-17' order by A;
drop table test_date05;

