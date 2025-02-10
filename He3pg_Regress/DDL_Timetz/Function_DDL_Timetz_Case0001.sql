-- @testpoint: Regress, Function, DDL_Timetz
-- @owner: chaiziqi

-- 测试用例 1：创建表，预期成功
DROP TABLE IF EXISTS TIMETZ_TBL;
CREATE TABLE TIMETZ_TBL (f1 time(2) with time zone);

