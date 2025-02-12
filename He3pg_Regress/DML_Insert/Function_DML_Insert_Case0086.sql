-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例86：插入数据到多级默认分区表，成功
INSERT INTO mlparted VALUES (40, 100);
INSERT INTO mlparted_def1 VALUES (42, 100);
INSERT INTO mlparted_def2 VALUES (54, 50);

