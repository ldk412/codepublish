-- @owner chenyingrui
-- @testpoint: time时间类型与数值相减，更新新的时间--更新秒值

DROP TABLE IF EXISTS test_time16;
CREATE TABLE test_time16 (name time);
INSERT INTO test_time16 VALUES ('11:22:33.456'- interval '30 seconds');
select * from test_time16;
DROP TABLE test_time16;
