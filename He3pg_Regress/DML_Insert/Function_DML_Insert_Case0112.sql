-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例112：插入数据到范围分区表，成功
INSERT INTO mcrparted VALUES (30, 21, 20);
INSERT INTO mcrparted5 VALUES (30, 21, 20);

