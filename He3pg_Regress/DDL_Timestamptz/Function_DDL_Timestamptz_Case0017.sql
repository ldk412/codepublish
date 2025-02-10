-- @testpoint: Regress, Function, DDL_Timestamptz
-- @owner: chaiziqi

-- 测试用例17：插入不支持的语法和范围，预期失败
-- 预期失败：不支持的年份格式
-- INSERT INTO TIMESTAMPTZ_TBL VALUES ('Feb 16 17:32:01 -0097');
-- 预期失败：不支持的年份格式
-- INSERT INTO TIMESTAMPTZ_TBL VALUES ('Feb 16 17:32:01 5097 BC');
