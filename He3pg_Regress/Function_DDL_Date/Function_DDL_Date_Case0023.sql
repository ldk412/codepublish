-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例23: 测试日期函数TO_CHAR的其他格式。预期结果：成功
--Step1: 测试自定义格式
SELECT TO_CHAR(CURRENT_DATE, 'YYYY/MM/DD') AS "Custom Format";


