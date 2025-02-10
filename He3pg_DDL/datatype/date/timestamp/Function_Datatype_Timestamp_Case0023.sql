-- @owner chenyingrui
-- @testpoint: 只输入日期，不输入时间

DROP TABLE IF EXISTS test_timestamp23;
CREATE TABLE test_timestamp23 (name TIMESTAMP);
INSERT INTO test_timestamp23 VALUES (TIMESTAMP '2018-09-16');
select * from test_timestamp23;
drop table test_timestamp23;