-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例1：基本tsvector测试，预期成功
SELECT '1'::tsvector;
-- SELECT '1 '::tsvector;
-- SELECT ' 1'::tsvector;
-- SELECT ' 1 '::tsvector;
-- SELECT '1 2'::tsvector;
