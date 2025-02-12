-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例89：插入数据到多级默认分区表，失败（违反分区约束）
INSERT INTO mlparted_def2 VALUES (34, 50);
-- 预期错误：ERROR:  new row for relation "mlparted_def2" violates partition constraint

