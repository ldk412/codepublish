-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例22: 测试日期函数TO_TIMESTAMP。预期结果：成功
--Step1: 测试从字符串转换为时间戳
SELECT TO_TIMESTAMP('20240101 12:30:00', 'YYYYMMDD HH24:MI:SS') AS "Convert String to Timestamp";


