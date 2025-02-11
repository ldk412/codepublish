-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- COALESCE 函数测试，预期成功
SELECT COALESCE(c_bigint, pk), COALESCE(c_text, pk::text)
FROM T
ORDER BY pk LIMIT 10;