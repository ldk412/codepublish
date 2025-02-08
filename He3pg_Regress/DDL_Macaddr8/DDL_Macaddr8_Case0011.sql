-- @testpoint: Regress, Function, Macaddr8
-- @owner: chenxumei

-- 测试用例11：验证macaddr8类型的位运算
-- 用例描述：验证macaddr8类型的位运算是否正确
-- Step1：验证按位取反
SELECT ~b FROM macaddr8_data;
-- Step2：验证按位与
SELECT b & '00:00:00:ff:ff:ff' FROM macaddr8_data;
-- Step3：验证按位或
SELECT b | '01:02:03:04:05:06' FROM macaddr8_data;
-- 预期结果：所有位运算均返回正确的结果

