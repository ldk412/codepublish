-- @owner chenyingrui
-- @testpoint: time时间类型与数值相加，更新新的时间--更新秒值

DROP TABLE IF EXISTS test_time13;
CREATE TABLE test_time13 (name time);
INSERT INTO test_time13 VALUES ('11:22:33.456' + interval '20 seconds');
select * from test_time13;
DROP TABLE test_time13;