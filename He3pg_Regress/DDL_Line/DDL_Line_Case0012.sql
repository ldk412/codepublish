-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例12：验证point类型是否与line相交
-- 用例描述：验证point类型是否与line相交。
SELECT point '(1,1)' @ line '[(0,0),(2,2)]';  -- true
SELECT point '(1,1)' @ line '[(0,0),(1,0)]';  -- false
-- 预期结果：返回布尔值，表示point是否与line相交

