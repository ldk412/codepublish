-- @testpoint: Regress, Function, DDL_Timestamp
-- @owner: chaiziqi

-- 测试用例17：插入闰年2月，1996年2月28日和29日的数据，预期成功（1996年是闰年）
INSERT INTO TIMESTAMP_TBL VALUES ('Feb 28 17:32:01 1996');
INSERT INTO TIMESTAMP_TBL VALUES ('Feb 29 17:32:01 1996');

