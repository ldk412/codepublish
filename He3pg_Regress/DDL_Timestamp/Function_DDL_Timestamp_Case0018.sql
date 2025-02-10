-- @testpoint: Regress, Function, DDL_Timestamp
-- @owner: chaiziqi

-- 测试用例18：插入平年2月，1997年2月28日和29日的数据，预期成功（1997年不是闰年，但2月28日是有效日期）
INSERT INTO TIMESTAMP_TBL VALUES ('Feb 28 17:32:01 1997');
-- 预期失败：1997年不是闰年，2月29日是无效日期
-- INSERT INTO TIMESTAMP_TBL VALUES ('Feb 29 17:32:01 1997');

