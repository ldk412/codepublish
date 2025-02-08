-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 删除约束并测试（预期成功）
ALTER TABLE main_table DROP CONSTRAINT main_table_a_key;