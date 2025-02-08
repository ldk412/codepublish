-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例11：验证point类型是否在line上
-- 用例描述：验证point类型是否在line上。
SELECT point '(1,1)' <@ line '[(0,0),(2,2)]';  -- true
SELECT point '(1,1)' <@ line '[(0,0),(1,0)]';  -- false
-- 预期结果：返回布尔值，表示point是否在line上

