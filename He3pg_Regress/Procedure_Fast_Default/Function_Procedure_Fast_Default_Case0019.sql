-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- ORDER BY 子句测试，预期成功
SELECT * FROM T ORDER BY c_bigint, c_text, pk LIMIT 10;
EXPLAIN (VERBOSE TRUE, COSTS FALSE)
SELECT * FROM T ORDER BY c_bigint, c_text, pk LIMIT 10;