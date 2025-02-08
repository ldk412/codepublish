-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 测试用例 2：插入带时区的时间值，预期成功（时区信息被接受但忽略）
INSERT INTO TIME_TBL VALUES ('02:03 PST');
INSERT INTO TIME_TBL VALUES ('11:59 EDT');

