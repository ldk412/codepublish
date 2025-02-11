-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例23：插入数据到分区表，失败（无分区）
INSERT INTO range_parted VALUES ('a', 11);
-- 预期错误：ERROR:  no partition of relation "range_parted" found for row

