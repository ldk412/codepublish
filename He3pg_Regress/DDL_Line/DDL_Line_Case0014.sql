-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例14：验证lseg类型是否与line相交
-- 用例描述：验证lseg类型是否与line相交。
SELECT lseg '[(1,1),(2,2)]' <@ line '[(0,0),(2,2)]';  -- true
SELECT lseg '[(1,1),(2,1)]' <@ line '[(0,0),(1,0)]';  -- false
-- 预期结果：返回布尔值，表示lseg是否与line相交

