-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例17：验证line类型之间的平行检查
-- 用例描述：验证line类型之间的平行检查是否正确。
SELECT line '[(0,0),(1,1)]' ?# line '[(1,0),(2,1)]';  -- false
SELECT line '[(0,0),(1,1)]' ?# line '[(1,0),(1,1)]';  -- true
-- 预期结果：返回布尔值，表示line是否平行

