-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例12: 测试日期格式化函数TO_CHAR。预期结果：成功
--Step1: 测试ISO格式
SELECT TO_CHAR(CURRENT_DATE, 'YYYY-MM-DD') AS "ISO Format";

--Step2: 测试其他常见格式
SELECT TO_CHAR(CURRENT_DATE, 'DD Mon YYYY') AS "Day Month Year";
SELECT TO_CHAR(CURRENT_DATE, 'Mon DD, YYYY') AS "Month Day, Year";
SELECT TO_CHAR(CURRENT_DATE, 'YYYY年MM月DD日') AS "Chinese Format";



