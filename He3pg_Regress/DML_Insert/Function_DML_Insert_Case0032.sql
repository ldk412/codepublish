-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例32：插入数据到多级分区表，成功
INSERT INTO part_ee_ff1 VALUES ('ff', 1);
INSERT INTO part_ee_ff2 VALUES ('ff', 11);

