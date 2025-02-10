-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例16: 测试日期函数AGE。预期结果：成功
--Step1: 测试年龄计算
SELECT AGE('2024-01-01'::date, '2000-01-01'::date) AS "Age Calculation";



