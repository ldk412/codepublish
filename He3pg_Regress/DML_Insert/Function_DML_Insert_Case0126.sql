-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例126：检查分区表的 RETURNING 列表中的整行变量是否有效，成功
CREATE TABLE returningwrtest (a int) PARTITION BY LIST (a);
CREATE TABLE returningwrtest1 PARTITION OF returningwrtest FOR VALUES IN (1);

