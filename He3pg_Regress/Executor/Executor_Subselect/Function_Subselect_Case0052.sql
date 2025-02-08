-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试涉及 PARAM_EXEC 参数的查询，成功
SELECT * FROM (
  SELECT min(unique1) FROM tenk1 AS a
  WHERE NOT EXISTS (SELECT 1 FROM tenk1 AS b WHERE b.unique2 = 10000)
) ss;