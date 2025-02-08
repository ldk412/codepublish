-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例4：验证money类型的减法运算
-- 用例描述：验证money类型的减法运算是否正确。
SELECT m - '123.45' FROM money_data;
-- 预期结果：查询结果为-$0.45

