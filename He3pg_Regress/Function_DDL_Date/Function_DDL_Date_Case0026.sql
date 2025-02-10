-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例26: 测试日期函数TO_CHAR的周数计算。预期结果：成功
--Step1: 测试ISO周数
SELECT TO_CHAR(CURRENT_DATE, 'YYYY-IW') AS "ISO Week Number";


