-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例129：插入数据到分区表并返回整行，成功
INSERT INTO returningwrtest VALUES (2, 'foo') RETURNING returningwrtest;
-- 预期结果：
--  returningwrtest 
-- -----------------
--  (2,foo)
-- (1 row)

DROP TABLE returningwrtest;