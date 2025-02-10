-- @owner chenyingrui
-- @testpoint: time时间类型与数值相减，更新新的时间--更新小时值

DROP TABLE IF EXISTS test_time14;
CREATE TABLE test_time14 (name time);
INSERT INTO test_time14 VALUES ('11:22:33.456'- interval '2 hours');
select * from test_time14;
DROP TABLE test_time14;
