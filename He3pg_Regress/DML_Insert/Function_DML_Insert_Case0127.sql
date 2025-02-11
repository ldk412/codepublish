-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例127：插入数据到分区表并返回整行，成功
INSERT INTO returningwrtest VALUES (1) RETURNING returningwrtest;
-- 预期结果：
--  returningwrtest 
-- -----------------
--  (1)
-- (1 row)

