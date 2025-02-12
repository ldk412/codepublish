-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例21: 测试日期函数TO_DATE。预期结果：成功
--Step1: 测试从字符串转换为日期
SELECT TO_DATE('20240101', 'YYYYMMDD') AS "Convert String to Date";


