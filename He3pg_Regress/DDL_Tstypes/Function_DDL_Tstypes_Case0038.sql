-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例38：测试tsvector的权重设置操作（错误输入），预期失败
-- 错误的权重设置
-- SELECT setweight('a:1 b:2'::tsvector, 'x'); -- 预期失败：无效的权重值
-- SELECT setweight('a:1 b:2'::tsvector, 'c', '{a,b,c}'); -- 预期失败：无效的权重值
-- SELECT setweight('a:1 b:2'::tsvector, 'c', ARRAY['a', 'b', 'c']); -- 预期失败：无效的权重值
-- SELECT setweight('a:1 b:2'::tsvector, 'c', ARRAY[NULL]); -- 预期失败：NULL值
