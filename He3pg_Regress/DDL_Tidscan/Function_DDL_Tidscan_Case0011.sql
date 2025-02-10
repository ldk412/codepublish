-- @testpoint: Regress, Function, DDL_Tidscan
-- @owner: chaiziqi

-- 结束当前事务
ROLLBACK;
-- 测试用例11：删除表，预期成功
DROP TABLE tidscan;