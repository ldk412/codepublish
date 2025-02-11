-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例99：插入数据到多级分区表，失败（无分区）
INSERT INTO mlparted VALUES (1, 45, 'c', 1);  -- goes to mlparted5_cd, fails
-- 预期错误：ERROR:  no partition of relation "mlparted5_cd" found for row

