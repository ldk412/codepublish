-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试类型推导，成功
SELECT *, pg_typeof(f1) FROM
  (SELECT 'foo' AS f1 FROM generate_series(1,3)) ss ORDER BY 1;