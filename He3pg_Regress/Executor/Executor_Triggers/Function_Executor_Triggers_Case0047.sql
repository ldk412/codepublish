-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 删除触发器（预期成功）
DROP TRIGGER modified_a ON main_table;
DROP TRIGGER modified_any ON main_table;
DROP TRIGGER insert_a ON main_table;
DROP TRIGGER delete_a ON main_table;
DROP TRIGGER insert_when ON main_table;
DROP TRIGGER delete_when ON main_table;