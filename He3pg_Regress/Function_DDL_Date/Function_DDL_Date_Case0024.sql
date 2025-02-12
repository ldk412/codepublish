-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例24: 测试日期函数TO_CHAR的国际化格式。预期结果：失败
--Step1: 测试法语格式
SELECT TO_CHAR(CURRENT_DATE, 'DD Mon YYYY', 'NLS_DATE_LANGUAGE = FRENCH') AS "French Format";


