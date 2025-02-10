-- @owner chenyingrui
-- @testpoint: time时间类型与数值相加，更新新的时间--更新分钟值

DROP TABLE IF EXISTS test_time12;
CREATE TABLE test_time12 (name time);
INSERT INTO test_time12 VALUES ('11:22:33.456' + interval '30 minutes');
select * from test_time12;
DROP TABLE test_time12;