-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例9：验证lseg类型与line类型之间的交叉检查
-- 用例描述：验证lseg类型与line类型之间的交叉检查是否正确
SELECT lseg '[(1,1),(5,5)]' ?# line '[(2,0),(0,2)]';  -- true
SELECT lseg '[(1,1),(5,5)]' ?# line '[(0,0),(1,0)]';  -- false
-- 预期结果：返回布尔值，表示lseg与line是否相交

