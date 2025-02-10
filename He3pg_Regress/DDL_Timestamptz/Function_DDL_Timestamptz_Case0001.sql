-- @testpoint: Regress, Function, DDL_Timestamptz
-- @owner: chaiziqi

-- 测试用例1：创建表，预期成功
-- 创建表，预期成功
DROP TABLE IF EXISTS TIMESTAMPTZ_TBL;
CREATE TABLE TIMESTAMPTZ_TBL (d1 timestamp(2) with time zone);

