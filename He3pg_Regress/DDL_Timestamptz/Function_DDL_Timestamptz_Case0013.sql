-- @testpoint: Regress, Function, DDL_Timestamptz
-- @owner: chaiziqi

-- 测试用例13：插入无效的时区数据，预期失败
-- 预期失败：'America/Does_not_exist' 不是有效的时区
-- INSERT INTO TIMESTAMPTZ_TBL VALUES ('19970710 173201 America/Does_not_exist');
