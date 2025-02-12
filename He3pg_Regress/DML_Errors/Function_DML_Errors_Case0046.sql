-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试堆栈深度检测，预期失败：stack depth limit exceeded
drop function if exists infinite_recurse();
CREATE FUNCTION infinite_recurse() RETURNS INT AS 'SELECT infinite_recurse()' LANGUAGE SQL;
SELECT infinite_recurse();

drop function infinite_recurse();