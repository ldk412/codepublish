-- @owner chenyingrui
-- @testpoint: 日期类型有效值测试

DROP TABLE IF EXISTS test_date11;
CREATE TABLE test_date11 (A INT,B date);
INSERT INTO test_date11 VALUES (1,'2018-09-13');
INSERT INTO test_date11 VALUES (2,'2018-09-17');
SELECT * FROM test_date11;
DROP TABLE test_date11;