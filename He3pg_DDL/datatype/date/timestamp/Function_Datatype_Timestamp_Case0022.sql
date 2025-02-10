-- @owner chenyingrui
-- @testpoint: 结合截取函数，返回timestamp至秒部分

DROP TABLE IF EXISTS test_timestamp22;
CREATE TABLE test_timestamp22 (name TIMESTAMP);
insert into  test_timestamp22 values (date_trunc('second', TIMESTAMP '2018-09-16 11:22:33.456'));
select * from test_timestamp22;
DROP TABLE IF EXISTS test_timestamp22;