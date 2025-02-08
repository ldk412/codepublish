-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例16：验证line类型与lseg类型之间的最近点计算
-- 用例描述：验证line类型与lseg类型之间的最近点计算是否正确。
SELECT line '[(0,0),(1,1)]' ## lseg '[(1,0),(2,0)]';
-- 预期结果：返回line与lseg之间的最近点

