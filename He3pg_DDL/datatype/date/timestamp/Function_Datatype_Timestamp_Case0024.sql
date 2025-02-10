-- @owner chenyingrui
-- @testpoint: 输入为空值-null

DROP TABLE IF EXISTS test_timestamp24;
CREATE TABLE test_timestamp24 (id int,name timestamp);
INSERT INTO test_timestamp24 VALUES (1,null);
SELECT * FROM test_timestamp24;
drop table test_timestamp24;