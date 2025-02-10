-- @owner chenyingrui
-- @testpoint: timestamp日期类型相减，合理报错ERROR: column "name" is of type timestamp without time zone but expression is of type interval

DROP TABLE IF EXISTS test_timestamp06;
CREATE TABLE test_timestamp06 (name timestamp);
insert into  test_timestamp06 values (timestamp '2018-09-17' -  timestamp '2018-09-16');
DROP TABLE IF EXISTS test_timestamp06;
