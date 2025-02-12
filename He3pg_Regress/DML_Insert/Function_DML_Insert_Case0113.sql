-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例113：插入数据到范围分区表，失败（违反分区约束）
INSERT INTO mcrparted4 VALUES (30, 21, 20);
-- 预期错误：ERROR:  new row for relation "mcrparted4" violates partition constraint
-- DETAIL:  Failing row contains (30, 21, 20).

