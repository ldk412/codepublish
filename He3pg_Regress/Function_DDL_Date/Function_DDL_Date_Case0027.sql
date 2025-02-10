-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例27: 测试日期函数TO_CHAR的季度计算。预期结果：成功
--Step1: 测试季度
SELECT TO_CHAR(CURRENT_DATE, 'YYYY-Q') AS "Quarter";



