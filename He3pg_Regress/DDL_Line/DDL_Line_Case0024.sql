-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例24：验证line类型之间的等值检查
-- 用例描述：验证line类型之间的等值检查是否正确
SELECT line '[(1,2),(3,4)]' = line '[(3,4),(4,5)]';  -- true
SELECT line '[(1,2),(3,4)]' = line '[(3,4),(4,4)]';  -- false
-- 预期结果：返回布尔值，表示line是否相等


