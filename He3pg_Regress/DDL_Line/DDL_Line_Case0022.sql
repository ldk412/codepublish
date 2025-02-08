-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例22：验证line类型是否垂直
-- 用例描述：验证line类型是否垂直
SELECT ?| line '[(0,0),(0,1)]';  -- true
SELECT ?| line '[(0,0),(1,1)]';  -- false
-- 预期结果：返回布尔值，表示line是否垂直

