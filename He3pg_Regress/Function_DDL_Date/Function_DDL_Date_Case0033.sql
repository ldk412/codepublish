-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例33: 测试日期函数TO_CHAR的时区偏移。预期结果：成功
--Step1: 测试时区偏移
SELECT TO_CHAR(CURRENT_TIMESTAMP AT TIME ZONE 'UTC+8', 'YYYY-MM-DD HH24:MI:SS') AS "UTC+8 Time";



