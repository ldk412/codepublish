-- @owner chenyingrui
-- @testpoint: timestamp日期类型与数值相加更新新的日期--添加一天

DROP TABLE IF EXISTS test_timestamp10;
CREATE TABLE test_timestamp10 (name TIMESTAMP);
INSERT INTO test_timestamp10 VALUES (timestamp '2018-09-17 11:22:33.456'+ interval '1 day');
select * from test_timestamp10;
DROP TABLE IF EXISTS test_timestamp10;