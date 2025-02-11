-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例49：插入数据到列表分区表，失败（分区不存在）
INSERT INTO part_ee_ff VALUES ('EE', 0);
-- 预期错误：ERROR:  no partition of relation "part_ee_ff" found for row

