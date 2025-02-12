-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例104：插入数据到分区表，失败（无分区）
RESET ROLE;
GRANT SELECT (b) ON key_desc_1 TO regress_insert_other_user;
SET ROLE regress_insert_other_user;
-- 显示分区键 (b)=(1)
INSERT INTO key_desc VALUES (1, 1);
-- 预期错误：ERROR:  no partition of relation "key_desc_1" found for row
-- Partition key of the failing row contains (b) = (1)

