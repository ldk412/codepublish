-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 错误的子查询更新：返回多行
UPDATE update_test SET (b,a) = (select a+1,b from update_test);

-- 预期错误：
-- ERROR:  more than one row returned by a subquery used as an expression