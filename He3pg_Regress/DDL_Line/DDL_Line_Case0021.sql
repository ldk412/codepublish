-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例21：验证line类型是否水平
-- 用例描述：验证line类型是否水平
SELECT ?- line '[(0,0),(1,0)]';  -- true
SELECT ?- line '[(0,0),(1,1)]';  -- false
-- 预期结果：返回布尔值，表示line是否水平

