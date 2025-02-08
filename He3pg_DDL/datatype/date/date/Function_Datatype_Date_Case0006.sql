-- @owner chenyingrui
-- @testpoint: 输入日期类型字符,合理报错ERROR: column "b" is of type date but expression is of type integer

DROP TABLE IF EXISTS test_date06;
CREATE TABLE test_date06 (A INT,B date);
INSERT INTO test_date06 VALUES (1,2018-09-16);
SELECT *  FROM test_date06;
drop table test_date06;