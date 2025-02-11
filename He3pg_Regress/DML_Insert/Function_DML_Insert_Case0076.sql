-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例76：插入数据到内部分区，失败（违反分区约束）
INSERT INTO mlparted1 (a, b) VALUES (2, 3);
-- 预期错误：ERROR:  new row for relation "mlparted1" violates partition constraint

