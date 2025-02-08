-- @owner chenyingrui
-- @testpoint: 日期类型相加,合理报错ERROR: operator does not exist: date + date

DROP TABLE IF EXISTS test_date13;
CREATE TABLE test_date13 (name date);
insert into  test_date13 values (date'2018-09-17' + date'2018-09-16');
select * from test_date13;
DROP TABLE test_date13;