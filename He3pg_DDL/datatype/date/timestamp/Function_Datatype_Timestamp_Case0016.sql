-- @owner chenyingrui
-- @testpoint: timestamp日期类型与数值相减更新新的日期--减少1分钟

DROP TABLE IF EXISTS test_date16;
CREATE TABLE test_date16 (name TIMESTAMP);
INSERT INTO test_date16 VALUES (TIMESTAMP '2018-09-17 11:22:33.456'- interval '1 minute');
select * from test_date16;
DROP TABLE IF EXISTS test_date16;
