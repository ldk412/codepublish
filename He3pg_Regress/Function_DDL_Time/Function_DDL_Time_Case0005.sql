-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 测试用例 5：插入带时区的时间值（预期失败，因为时区偏移量未知）
-- 插入失败：时区偏移量未知
INSERT INTO TIME_TBL VALUES ('15:36:39 America/New_York');

