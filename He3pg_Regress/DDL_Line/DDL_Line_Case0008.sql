-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例8：验证point类型与line类型之间的距离计算
-- 用例描述：验证point类型与line类型之间的距离计算是否正确
SELECT point '(-1,1)' <-> line '[(-3,0),(-4,0)]';
-- 预期结果：返回point与line之间的距离

