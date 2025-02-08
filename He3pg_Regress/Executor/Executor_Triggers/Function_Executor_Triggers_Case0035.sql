-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 更新数据并测试触发器（预期成功）
UPDATE main_table SET a = a + 2 WHERE b > 100;