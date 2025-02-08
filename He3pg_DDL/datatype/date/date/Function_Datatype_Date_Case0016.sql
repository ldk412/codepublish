-- @owner chenyingrui
-- @testpoint: 输入为特殊字符，合理报错ERROR: invalid input syntax for type date: "~"

DROP TABLE IF EXISTS test_date16;
CREATE TABLE test_date16 (name date);
INSERT INTO test_date16 VALUES (date '~');
select * from test_date16;
DROP TABLE test_date16;