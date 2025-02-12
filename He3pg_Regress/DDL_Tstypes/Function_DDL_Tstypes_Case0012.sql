-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例12：tsquery复杂连接操作，预期成功
SELECT 'a' <-> 'b & d'::tsquery;
SELECT 'a & g' <-> 'b & d'::tsquery;
SELECT 'a & g' <-> 'b | d'::tsquery;
SELECT 'a & g' <-> 'b <-> d'::tsquery;
