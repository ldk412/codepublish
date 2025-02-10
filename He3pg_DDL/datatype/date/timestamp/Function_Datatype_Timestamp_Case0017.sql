-- @owner chenyingrui
-- @testpoint: timestamp日期类型与数值相减更新新的日期--减少1秒

DROP TABLE IF EXISTS test_date14;
CREATE TABLE test_date14 (name TIMESTAMP);
INSERT INTO test_date14 VALUES (TIMESTAMP '2018-09-17 11:22:33.456'- interval '1 second');
select * from test_date14;
DROP TABLE IF EXISTS test_date14;
