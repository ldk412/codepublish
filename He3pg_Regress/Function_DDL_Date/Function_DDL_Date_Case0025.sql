-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例25: 测试日期函数TO_CHAR的时区处理。预期结果：成功
--Step1: 测试时区格式
SELECT TO_CHAR(CURRENT_TIMESTAMP AT TIME ZONE 'UTC', 'YYYY-MM-DD HH24:MI:SS') AS "UTC Time";


