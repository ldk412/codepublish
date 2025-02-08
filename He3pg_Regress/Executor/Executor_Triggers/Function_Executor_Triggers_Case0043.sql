-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 删除数据并测试触发器（预期成功）
DELETE FROM main_table WHERE a IN (123, 456);