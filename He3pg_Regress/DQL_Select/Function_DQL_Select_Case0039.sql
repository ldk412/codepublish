-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例39：测试排序和过滤，成功
CREATE FUNCTION sillysrf(int) RETURNS SETOF int AS
  'VALUES (1), (10), (2), ($1)' LANGUAGE SQL IMMUTABLE;
SELECT sillysrf(42);
-- 预期结果：返回 VALUES 列表中的值

