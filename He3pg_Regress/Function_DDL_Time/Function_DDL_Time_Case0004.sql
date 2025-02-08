-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 测试用例 4：插入带时区的完整时间戳（应成功，但时区被忽略）
INSERT INTO TIME_TBL VALUES ('2003-03-07 15:36:39 America/New_York');
INSERT INTO TIME_TBL VALUES ('2003-07-07 15:36:39 America/New_York');

