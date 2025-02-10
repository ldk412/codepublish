-- @owner chenyingrui
-- @testpoint: time时间类型与数值相加，更新新的时间--更新小时值

DROP TABLE IF EXISTS test_time11;
CREATE TABLE test_time11 (name time);
INSERT INTO test_time11 VALUES ('11:22:33.456' + interval '3 hours');
select * from test_time11;
DROP TABLE test_time11;