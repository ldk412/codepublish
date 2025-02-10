-- @owner chenyingrui
-- @testpoint: 输入为空值-空字符串 合理报错ERROR: invalid input syntax for type timestamp: ""

DROP TABLE IF EXISTS test_timestamp25;
CREATE TABLE test_timestamp25 (id int,name timestamp);
INSERT INTO test_timestamp25 VALUES (1,'');
SELECT * FROM test_timestamp25;
drop table test_timestamp25;