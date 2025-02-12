-- @testpoint: Regress, Function, DDL_Tstypes
-- @owner: chaiziqi

-- 测试用例39：测试tsvector的过滤操作（错误输入），预期失败
-- 错误的过滤操作
SELECT ts_filter('a:1 b:2'::tsvector, '{a,b,c}'); -- 预期失败：无效的过滤条件
SELECT ts_filter('a:1 b:2'::tsvector, ARRAY['a', 'b', 'c']); -- 预期失败：无效的过滤条件
SELECT ts_filter('a:1 b:2'::tsvector, ARRAY[NULL]); -- 预期失败：NULL值
SELECT ts_filter('a:1 b:2'::tsvector, ARRAY[]); -- 预期失败：空数组
