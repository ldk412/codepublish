-- @owner chenyingrui
-- @testpoint: 结合截取函数，返回timestamp的日期+小时部分

DROP TABLE IF EXISTS test_timestamp20;
CREATE TABLE test_timestamp20 (name TIMESTAMP);
insert into  test_timestamp20 values (date_trunc('hour', TIMESTAMP '2018-09-16 11:22:33.456'));
select * from test_timestamp20;
DROP TABLE IF EXISTS test_timestamp20;