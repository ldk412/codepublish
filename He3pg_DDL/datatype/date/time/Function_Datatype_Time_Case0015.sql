-- @owner chenyingrui
-- @testpoint: time时间类型与数值相减，更新新的时间--更新分钟值

DROP TABLE IF EXISTS test_time15;
CREATE TABLE test_time15 (name time);
INSERT INTO test_time15 VALUES ('11:22:33.456'- interval '20 minutes');
select * from test_time15;
DROP TABLE test_time15;
