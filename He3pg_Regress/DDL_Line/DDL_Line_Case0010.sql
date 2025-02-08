-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例10：验证line类型与box类型之间的交叉检查
-- 用例描述：验证line类型与box类型之间的交叉检查是否正确
SELECT line '[(0,0),(1,1)]' ?# box '(0,0,2,2)';  -- true
SELECT line '[(3,0),(4,1)]' ?# box '(0,0,2,2)';  -- false
-- 预期结果：返回布尔值，表示line与box是否相交

