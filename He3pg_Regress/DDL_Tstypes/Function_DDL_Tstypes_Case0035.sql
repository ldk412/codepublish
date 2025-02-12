-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例35：测试tsvector的编辑操作（错误输入），预期失败
-- 错误的tsvector输入
-- SELECT 'a:1,2A b:3C c:4D d:5E'::tsvector; -- 预期失败：位置信息格式错误

