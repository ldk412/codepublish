-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例87：插入数据到多级默认分区表，失败（无分区）
INSERT INTO mlparted VALUES (70, 100);
-- 预期错误：ERROR:  no partition of relation "mlparted_def" found for row

