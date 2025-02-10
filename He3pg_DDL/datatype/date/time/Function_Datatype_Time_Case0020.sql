-- @owner chenyingrui
-- @testpoint: 插入null值

DROP TABLE IF EXISTS test_time20;
CREATE TABLE test_time20 (id int,name time);
INSERT INTO test_time20 VALUES (1,null);
SELECT * FROM test_time20;
drop table test_time20;