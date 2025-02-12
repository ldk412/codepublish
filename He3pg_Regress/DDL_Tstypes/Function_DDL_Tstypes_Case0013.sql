-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例13：tsquery复杂连接操作，预期成功
SELECT tsquery_phrase('a <3> g', 'b & d', 10);

