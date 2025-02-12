-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--创建表
DROP TABLE if exists int8_tbl;
CREATE TABLE int8_tbl(a text, b text);
INSERT INTO int8_tbl(a, b) VALUES('fa', 'fb');
-- 测试行比较语义，预期失败
select * from int8_tbl i8 where i8 in (row(123,456)); -- fail, type mismatch
--  ERROR: cannot compare dissimilar column types text and integer at record column 1
--清理资源
drop  table if exists int8_tbl;