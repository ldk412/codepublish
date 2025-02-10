-- @testpoint: Regress, Function, DDL_Timestamp
-- @owner: chaiziqi

-- 测试用例20：插入闰年年末，2000年12月31日的数据，预期成功（2000年是闰年）
INSERT INTO TIMESTAMP_TBL VALUES ('Dec 31 17:32:01 2000');
INSERT INTO TIMESTAMP_TBL VALUES ('Jan 01 17:32:01 2001');

-- 清理测试环境
DROP TABLE TIMESTAMP_TBL;