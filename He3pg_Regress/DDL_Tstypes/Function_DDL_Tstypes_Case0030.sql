-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例30：tsvector编辑操作失败案例，预期失败
-- array_to_tsvector must sort and de-dup
-- SELECT array_to_tsvector(ARRAY['foo','bar','baz','bar']);

