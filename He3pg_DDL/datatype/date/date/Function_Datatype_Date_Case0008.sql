-- @owner chenyingrui
-- @testpoint: 日期型数据与数值相减，更新新的日期

DROP TABLE IF EXISTS test_date08;
CREATE TABLE test_date08 (name date);
INSERT INTO test_date08 VALUES ( DATE '2018-09-17'- 1);
select * from test_date08;
DROP TABLE test_date08;