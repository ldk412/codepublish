-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例15：验证point类型与line类型之间的最近点计算
-- 用例描述：验证point类型与line类型之间的最近点计算是否正确。
SELECT point '(0,1)' ## line '[(0,0),(1,1)]';
-- 预期结果：返回point与line之间的最近点

