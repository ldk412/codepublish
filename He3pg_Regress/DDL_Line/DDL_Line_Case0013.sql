-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例13：验证lseg类型是否在line上
-- 用例描述：验证lseg类型是否在line上。
SELECT lseg '[(1,1),(2,2)]' <@ line '[(0,0),(2,2)]';  -- true
SELECT lseg '[(1,1),(2,1)]' <@ line '[(0,0),(1,0)]';  -- false
-- 预期结果：返回布尔值，表示lseg是否在line上

