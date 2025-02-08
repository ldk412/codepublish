-- @owner chenyingrui
-- @testpoint: 日期类型相减,合理报错ERROR: column "name" is of type date but expression is of type integer

DROP TABLE IF EXISTS test_date12;
CREATE TABLE test_date12 (name date);
insert into  test_date12 values (date'2018-09-17' - date'2018-09-16');
select * from test_date12;
DROP TABLE test_date12;