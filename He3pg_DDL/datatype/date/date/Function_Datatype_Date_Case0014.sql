-- @owner chenyingrui
-- @testpoint: 结合update，更新日期

DROP TABLE IF EXISTS test_date14;
CREATE TABLE test_date14 (A INT,B DATE);
INSERT INTO test_date14 VALUES (1,DATE '2018-09-16');
update test_date14 set B = DATE '2088-09-01' where B = DATE '2018-09-16';
select A,B from test_date14 order by A;
drop table test_date14;