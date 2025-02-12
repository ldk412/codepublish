-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例71：插入数据到多级分区表，失败（分区不存在）
INSERT INTO mlparted (a, b) VALUES (1, 5);
-- 预期错误：ERROR:  no partition of relation "mlparted1" found for row

