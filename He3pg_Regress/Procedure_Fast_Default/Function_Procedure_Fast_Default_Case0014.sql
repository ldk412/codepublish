-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- 测试易变表达式作为默认值，预期触发重写
ALTER TABLE T ADD COLUMN c2 TIMESTAMP DEFAULT clock_timestamp();
-- 预期输出：NOTICE:  rewriting table t for reason 2
SELECT comp();