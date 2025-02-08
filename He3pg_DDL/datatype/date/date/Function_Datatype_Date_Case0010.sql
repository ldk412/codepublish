-- @owner chenyingrui
-- @testpoint: 结合日期函数，在DATE减少月份得到新日期

DROP TABLE IF EXISTS test_date10;
CREATE TABLE test_date10 (name date);
INSERT INTO test_date10 VALUES (ADD_MONTHS(date '2018-09-11', -1));
SELECT * FROM test_date10;
DROP TABLE test_date10;
