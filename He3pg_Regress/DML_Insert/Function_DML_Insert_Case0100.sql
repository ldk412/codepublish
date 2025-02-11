-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例100：插入数据到多级分区表，失败（无分区）
INSERT INTO mlparted VALUES (1, 45, 'f', 1);  -- goes to mlparted5, fails
-- 预期错误：ERROR:  no partition of relation "mlparted5" found for row

