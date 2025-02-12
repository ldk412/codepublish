-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例4：基本tsquery测试，预期成功
SELECT '1'::tsquery;
-- SELECT '1 '::tsquery;
-- SELECT ' 1'::tsquery;
-- SELECT ' 1 '::tsquery;
-- SELECT '''1 2'''::tsquery;

