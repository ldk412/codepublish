-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例34: 测试日期函数TO_CHAR的时区名称。预期结果：成功
--Step1: 测试时区名称
SELECT TO_CHAR(CURRENT_TIMESTAMP AT TIME ZONE 'America/New_York', 'YYYY-MM-DD HH24:MI:SS TZR') AS "New York Time with Zone";



