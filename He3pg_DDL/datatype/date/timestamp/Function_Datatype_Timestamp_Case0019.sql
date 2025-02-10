-- @owner chenyingrui
-- @testpoint: 结合截取函数，返回timestamp的日期部分

DROP TABLE IF EXISTS test_timestamp19;
CREATE TABLE test_timestamp19 (name TIMESTAMP);
insert into  test_timestamp19 values (date_trunc('day', TIMESTAMP '2018-09-16 11:22:33.456'));
select * from test_timestamp19;
DROP TABLE IF EXISTS test_timestamp19;