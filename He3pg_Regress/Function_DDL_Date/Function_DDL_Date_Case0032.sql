-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例32: 测试日期函数TO_CHAR的时区转换。预期结果：成功
--Step1: 测试时区转换
SELECT TO_CHAR(CURRENT_TIMESTAMP AT TIME ZONE 'Asia/Shanghai', 'YYYY-MM-DD HH24:MI:SS') AS "Shanghai Time";



