-- @owner chenyingrui
-- @testpoint: timestamp日期类型与数值相加更新新的日期--添加2小时

DROP TABLE IF EXISTS test_timestamp11;
CREATE TABLE test_timestamp11 (name TIMESTAMP);
INSERT INTO test_timestamp11 VALUES (timestamp '2018-09-17 11:22:33.456'+ interval '2 hours');
select * from test_timestamp11;
DROP TABLE IF EXISTS test_timestamp11;