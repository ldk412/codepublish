-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例111：插入数据到范围分区表，失败（违反分区约束）
INSERT INTO mcrparted5 VALUES (11, 1, -1);
-- 预期错误：ERROR:  new row for relation "mcrparted5" violates partition constraint
-- DETAIL:  Failing row contains (11, 1, -1).

