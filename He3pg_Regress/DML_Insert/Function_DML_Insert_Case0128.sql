-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例128：检查 RETURNING 列表中的整行变量是否按需转换，成功
ALTER TABLE returningwrtest ADD COLUMN b text;
CREATE TABLE returningwrtest2 (b text, c int, a int);
ALTER TABLE returningwrtest2 DROP COLUMN c;
ALTER TABLE returningwrtest ATTACH PARTITION returningwrtest2 FOR VALUES IN (2);

