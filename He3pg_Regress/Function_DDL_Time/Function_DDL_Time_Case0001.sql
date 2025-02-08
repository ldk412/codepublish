-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 前提准备：创建表，预期成功
DROP TABLE IF EXISTS TIME_TBL;
CREATE TABLE TIME_TBL (f1 time(2));

-- 测试用例 1：插入基本时间值，预期成功
INSERT INTO TIME_TBL VALUES ('00:00');
INSERT INTO TIME_TBL VALUES ('01:00');

