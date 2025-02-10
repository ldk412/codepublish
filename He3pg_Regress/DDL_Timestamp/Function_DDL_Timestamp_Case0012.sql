-- @testpoint: Regress, Function, DDL_Timestamp
-- @owner: chaiziqi

-- 测试用例12：插入其他日期样式数据，预期成功
INSERT INTO TIMESTAMP_TBL VALUES ('1997.041 17:32:01 UTC');
INSERT INTO TIMESTAMP_TBL VALUES ('19970210 173201 America/New_York');

