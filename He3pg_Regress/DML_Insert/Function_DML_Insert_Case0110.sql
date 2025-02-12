-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例110：插入数据到范围分区表，失败（无分区）
INSERT INTO mcrparted VALUES (11, 1, -1);
-- 预期错误：ERROR:  no partition of relation "mcrparted" found for row
-- DETAIL:  Partition key of the failing row contains (a, abs(b), c) = (11, 1, -1).

