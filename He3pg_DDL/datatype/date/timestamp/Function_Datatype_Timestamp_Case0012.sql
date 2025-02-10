-- @owner chenyingrui
-- @testpoint: timestamp日期类型与数值相加更新新的日期--添加30分钟

DROP TABLE IF EXISTS test_timestamp12;
CREATE TABLE test_timestamp12 (name TIMESTAMP);
INSERT INTO test_timestamp12 VALUES (timestamp '2018-09-17 11:22:33.456'+ interval '30 minutes');
select * from test_timestamp12;
DROP TABLE IF EXISTS test_timestamp12;