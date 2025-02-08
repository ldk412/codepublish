-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例7：验证lseg类型与line类型之间的距离计算
-- 用例描述：验证lseg类型与line类型之间的距离计算是否正确
SELECT lseg '[(1,1),(2,1)]' <-> line '[(-1,-1),(-2,-1)]';
-- 预期结果：返回lseg与line之间的距离

