-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例29：插入数据到列表分区表，成功
INSERT INTO part_cc_dd VALUES ('cC', 1);
INSERT INTO part_null VALUES (null, 0);

