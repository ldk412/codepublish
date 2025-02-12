-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例31：插入数据到多级分区表，失败（违反分区约束）
INSERT INTO part_ee_ff1 VALUES ('EE', 11);
-- 预期错误：ERROR:  new row for relation "part_ee_ff1" violates partition constraint

INSERT INTO part_ee_ff1 VALUES ('cc', 1);
-- 预期错误：ERROR:  new row for relation "part_ee_ff1" violates partition constraint

