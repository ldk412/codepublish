-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例36：测试tsvector和tsquery的匹配操作（错误输入），预期失败，返回false
-- 错误的tsvector和tsquery匹配
-- SELECT 'a:1 b:2'::tsvector @@ 'a & b:AC'::tsquery; -- 预期失败：tsquery格式错误
-- SELECT 'a:1 b:2'::tsvector @@ 'a <-> b:AC'::tsquery; -- 预期失败：tsquery格式错误
-- SELECT 'a:1 b:2'::tsvector @@ 'a <2> b:AC'::tsquery; -- 预期失败：tsquery格式错误
-- SELECT 'a:1 b:2'::tsvector @@ 'a & b:AC & c'::tsquery; -- 预期失败：tsquery格式错误

