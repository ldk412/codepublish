-- @owner chenyingrui
-- @testpoint: 插入含时区time类型正常值

DROP TABLE IF EXISTS test_time17;
CREATE TABLE test_time17 (name time);
INSERT INTO test_time17 VALUES (time '04:05:06 PST');
INSERT INTO test_time17 VALUES (time '15:05:55 PST');
select * from test_time17;
DROP TABLE IF EXISTS test_time17;