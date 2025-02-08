-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例23：验证通过两个点创建line类型
-- 用例描述：验证通过两个点创建line类型是否正确
SELECT line(point '(1,2)', point '(3,4)');
-- 预期结果：返回通过两个点创建的line

