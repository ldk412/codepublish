-- @owner chenyingrui
-- @testpoint: 插入特殊字符，合理报错

DROP TABLE IF EXISTS test_time22;
CREATE TABLE test_time22 (name time);
INSERT INTO test_time22 VALUES (time 'r');
INSERT INTO test_time22 VALUES (time '~');
DROP TABLE test_time22;