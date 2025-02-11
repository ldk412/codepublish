-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例34：测试tsvector和tsquery的匹配操作（错误输入），预期失败
-- 错误的tsquery语法
-- SELECT 'a |'::tsquery; -- 预期失败：缺少操作数
-- SELECT 'a & !'::tsquery; -- 预期失败：缺少操作数
-- SELECT 'a <->'::tsquery; -- 预期失败：缺少操作数
-- SELECT 'a <2>'::tsquery; -- 预期失败：缺少操作数

