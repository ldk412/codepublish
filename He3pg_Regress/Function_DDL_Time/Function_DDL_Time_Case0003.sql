-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 测试用例 3：插入更多时间值，预期成功
INSERT INTO TIME_TBL VALUES ('12:00');
INSERT INTO TIME_TBL VALUES ('12:01');
INSERT INTO TIME_TBL VALUES ('23:59');
INSERT INTO TIME_TBL VALUES ('11:59:59.99 PM');