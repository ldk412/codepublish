-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例35: 测试日期函数TO_CHAR的时区缩写。预期结果：成功
--Step1: 测试时区缩写
SELECT TO_CHAR(CURRENT_TIMESTAMP AT TIME ZONE 'America/New_York', 'YYYY-MM-DD HH24:MI:SS TZ') AS "New York Time with Abbreviation";
