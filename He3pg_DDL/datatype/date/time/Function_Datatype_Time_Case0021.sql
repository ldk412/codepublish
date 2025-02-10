-- @owner chenyingrui
-- @testpoint: 插入空值 合理报错ERROR: invalid input syntax for type time: ""

DROP TABLE IF EXISTS test_time21;
CREATE TABLE test_time21 (id int,name time);
INSERT INTO test_time21 VALUES (1,'');
SELECT * FROM test_time21;
drop table test_time21;