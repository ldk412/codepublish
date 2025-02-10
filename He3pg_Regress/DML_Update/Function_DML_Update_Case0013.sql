-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 错误的 ROW 表达式更新
UPDATE update_test SET (a,b) = (v.*) FROM (VALUES(21, 101)) AS v(i, j)
WHERE update_test.a = v.i;

-- 预期错误：
-- ERROR:  source for a multiple-column UPDATE item must be a sub-SELECT or ROW() expression
-- LINE 1: UPDATE update_test SET (a,b) = (v.*) FROM (VALUES(21, 101)) ...
--                                         ^