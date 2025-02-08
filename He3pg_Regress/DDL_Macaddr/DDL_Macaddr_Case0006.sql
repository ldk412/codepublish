-- @testpoint: Regress, Function, Macaddr
-- @owner: chenxumei

-- 测试用例6：验证macaddr类型的位运算
-- 用例描述：验证macaddr类型的位运算是否正确。
-- Step1：验证按位取反
SELECT ~b FROM macaddr_data;
-- 预期结果：返回字段b的按位取反结果
-- Step2：验证按位与
SELECT b & '00:00:00:ff:ff:ff' FROM macaddr_data;
-- 预期结果：返回字段b与'00:00:00:ff:ff:ff'的按位与结果
-- Step3：验证按位或
SELECT b | '01:02:03:04:05:06' FROM macaddr_data;
-- 预期结果：返回字段b与'01:02:03:04:05:06'的按位或结果

