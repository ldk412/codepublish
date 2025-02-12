-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例108：插入 NULL 值到范围分区表，失败
INSERT INTO mcrparted VALUES (NULL, NULL, NULL);
-- 预期错误：ERROR:  no partition of relation "mcrparted" found for row
-- DETAIL:  Partition key of the failing row contains (a, abs(b), c) = (null, null, null).

