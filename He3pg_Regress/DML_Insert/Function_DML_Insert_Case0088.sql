-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例88：插入数据到多级默认分区表，失败（违反分区约束）
INSERT INTO mlparted_def1 VALUES (52, 50);
-- 预期错误：ERROR:  new row for relation "mlparted_def1" violates partition constraint

