-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例29：测试tsvector的转换操作array_to_tsvector，预期成功
SELECT array_to_tsvector(ARRAY['base','hidden','rebel','spaceship','strike']);
-- array_to_tsvector must sort and de-dup
SELECT array_to_tsvector(ARRAY['foo','bar','baz','bar']);

