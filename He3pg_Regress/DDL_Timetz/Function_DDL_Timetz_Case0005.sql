-- @testpoint: Regress, Function, DDL_Timetz
-- @owner: chaiziqi

-- 测试用例 5：插入不带日期的时间数据（预期失败）
-- 这种情况应该失败，因为没有指定时区
-- INSERT INTO TIMETZ_TBL VALUES ('15:36:39 m2');

