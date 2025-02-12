-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例2：特殊字符和转义的tsvector测试，预期成功
-- SELECT '''1 2'''::tsvector;
SELECT E'''1 \\''2'''::tsvector;
-- SELECT E'''1 \\''2''3'::tsvector;
-- SELECT E'''1 \\''2'' 3'::tsvector;
-- SELECT E'''1 \\''2'' '' 3'' 4 '::tsvector;

