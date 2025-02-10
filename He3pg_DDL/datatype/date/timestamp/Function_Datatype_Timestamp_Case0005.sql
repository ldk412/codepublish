-- @owner chenyingrui
-- @testpoint: timestamp日期类型相加，合理报错ERROR: operator does not exist: timestamp without time zone + timestamp without time zone

DROP TABLE IF EXISTS test_timestamp05;
CREATE TABLE test_timestamp05 (name timestamp);
insert into  test_timestamp05 values (timestamp '2018-09-17' +  timestamp '2018-09-16');
DROP TABLE IF EXISTS test_timestamp05;