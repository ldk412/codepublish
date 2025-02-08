-- @owner chenyingrui
-- @testpoint: 输入为字母/非隐式字符串，合理报错ERROR: invalid input syntax for type date: "r"

DROP TABLE IF EXISTS test_date17;
CREATE TABLE test_date17 (name date);
INSERT INTO test_date17 VALUES (date 'r');
select * from test_date17;
DROP TABLE test_date17;