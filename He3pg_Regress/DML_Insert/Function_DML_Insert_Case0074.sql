-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例74：插入数据到多级分区表，失败（违反约束）
INSERT INTO mlparted VALUES (1, 2);
-- 预期错误：ERROR:  new row for relation "mlparted11" violates check constraint "check_b"

