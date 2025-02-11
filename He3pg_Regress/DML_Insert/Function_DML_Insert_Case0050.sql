-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例50：插入数据到列表分区表，成功
INSERT INTO list_parted VALUES ('EE', 1);
INSERT INTO part_ee_ff VALUES ('EE', 10);

