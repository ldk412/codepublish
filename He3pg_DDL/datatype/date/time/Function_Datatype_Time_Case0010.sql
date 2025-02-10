-- @owner chenyingrui
-- @testpoint: 输入字符串型日期，类型前加time进行转换

DROP TABLE IF EXISTS test_time10;
CREATE TABLE test_time10 (A INT,B time);
INSERT INTO test_time10 VALUES (1,time '11:22:33.456');
INSERT INTO test_time10 VALUES (2,time '23:45:56.789');
SELECT * FROM test_time10;
drop table test_time10;
