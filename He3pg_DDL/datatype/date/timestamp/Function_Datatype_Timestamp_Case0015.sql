-- @owner chenyingrui
-- @testpoint: timestamp日期类型与数值相减更新新的日期--减少1小时

DROP TABLE IF EXISTS test_date15;
CREATE TABLE test_date15 (name TIMESTAMP);
INSERT INTO test_date15 VALUES (TIMESTAMP '2018-09-17 11:22:33.456'- interval '1 hour');
select * from test_date15;
DROP TABLE IF EXISTS test_date15;
