-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例19：验证line类型之间的垂直检查
-- 用例描述：验证line类型之间的垂直检查是否正确。
SELECT line '[(0,0),(1,1)]' ?|| line '[(1,0),(2,1)]';  -- true
SELECT line '[(0,0),(1,1)]' ?|| line '[(1,0),(1,1)]';  -- false
-- 预期结果：返回布尔值，表示line是否垂直

