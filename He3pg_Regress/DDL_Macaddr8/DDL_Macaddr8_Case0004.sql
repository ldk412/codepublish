-- @testpoint: Regress, Function, Macaddr8
-- @owner: chenxumei

-- 测试用例4：验证macaddr8类型转换为EUI-64格式
-- 用例描述：验证macaddr8类型转换为EUI-64格式的功能
-- Step1：验证macaddr8转换为EUI-64格式
SELECT macaddr8_set7bit('00:08:2b:01:02:03'::macaddr8);
-- 预期结果：查询成功，返回转换后的EUI-64格式值

