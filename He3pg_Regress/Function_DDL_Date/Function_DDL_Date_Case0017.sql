-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例17: 测试日期函数NOW和CURRENT_DATE。预期结果：成功
--Step1: 测试NOW函数
SELECT NOW() AS "Current Timestamp";

--Step2: 测试CURRENT_DATE函数
SELECT CURRENT_DATE AS "Current Date";


