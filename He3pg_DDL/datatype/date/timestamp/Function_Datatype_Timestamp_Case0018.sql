-- @owner chenyingrui
-- @testpoint: 在DATE增加/减少月份得到新日期

DROP TABLE IF EXISTS test_timestamp18;
CREATE TABLE test_timestamp18 (name TIMESTAMP);
INSERT INTO test_timestamp18 VALUES (TIMESTAMP '2018-09-18 11:22:33.456' + interval '1 month');
INSERT INTO test_timestamp18 VALUES (TIMESTAMP '2018-09-18 11:22:33.456' - interval '1 month');
select * from test_timestamp18;
DROP TABLE IF EXISTS test_timestamp18;