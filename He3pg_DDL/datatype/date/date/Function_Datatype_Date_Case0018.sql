-- @owner chenyingrui
-- @testpoint: 插入空值null

DROP TABLE IF EXISTS test_date18;
CREATE TABLE test_date18 (id int,name date);
INSERT INTO test_date18 VALUES (1,null);
select * from test_date18;
DROP TABLE test_date18;