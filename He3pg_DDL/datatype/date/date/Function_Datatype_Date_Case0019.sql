-- @owner chenyingrui
-- @testpoint: 插入空字符串 合理报错ERROR: invalid input syntax for type date: ""

DROP TABLE IF EXISTS test_date19;
CREATE TABLE test_date19 (id int,name date);
INSERT INTO test_date19 VALUES (1,'');
select * from test_date19;
DROP TABLE test_date19;