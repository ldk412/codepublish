-- @owner chenyingrui
-- @testpoint: 结合截取函数，返回timestamp至分钟部分

DROP TABLE IF EXISTS test_timestamp21;
CREATE TABLE test_timestamp21 (name TIMESTAMP);
insert into  test_timestamp21 values (date_trunc('minute', TIMESTAMP '2018-09-16 11:22:33.456'));
select * from test_timestamp21;
DROP TABLE IF EXISTS test_timestamp21;