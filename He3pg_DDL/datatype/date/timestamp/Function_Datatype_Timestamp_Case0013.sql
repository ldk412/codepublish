-- @owner chenyingrui
-- @testpoint: timestamp日期类型与数值相加更新新的日期--添加20秒

DROP TABLE IF EXISTS test_timestamp13;
CREATE TABLE test_timestamp13 (name TIMESTAMP);
INSERT INTO test_timestamp13 VALUES (timestamp '2018-09-17 11:22:33.456'+ interval '20 seconds');
select * from test_timestamp13;
DROP TABLE IF EXISTS test_timestamp13;