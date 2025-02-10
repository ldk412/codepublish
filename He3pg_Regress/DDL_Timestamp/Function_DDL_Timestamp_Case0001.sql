-- @testpoint: Regress, Function, DDL_Timestamp
-- @owner: chaiziqi

-- 测试用例1：创建表，预期成功
DROP TABLE IF EXISTS TIMESTAMP_TBL;
CREATE TABLE TIMESTAMP_TBL (d1 timestamp(2) without time zone);

