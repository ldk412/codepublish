-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 创建触发器并测试（预期成功）
DROP TRIGGER after_upd_row_trig ON main_table;
CREATE TRIGGER before_upd_a_row_trig BEFORE UPDATE OF a ON main_table
FOR EACH ROW EXECUTE PROCEDURE trigger_func('before_upd_a_row');
CREATE TRIGGER after_upd_b_row_trig AFTER UPDATE OF b ON main_table
FOR EACH ROW EXECUTE PROCEDURE trigger_func('after_upd_b_row');
CREATE TRIGGER after_upd_a_b_row_trig AFTER UPDATE OF a, b ON main_table
    FOR EACH ROW EXECUTE PROCEDURE trigger_func('after_upd_a_b_row');