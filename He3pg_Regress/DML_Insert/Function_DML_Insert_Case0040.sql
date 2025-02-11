-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例40：验证分区表的元组，失败
INSERT INTO range_parted VALUES ('a', 0);
-- 预期错误：ERROR:  no partition of relation "range_parted" found for row

INSERT INTO range_parted VALUES ('a', 20);
-- 预期错误：ERROR:  no partition of relation "range_parted" found for row

-- 分区键 (b+0) 为 NULL
INSERT INTO range_parted VALUES ('a');
-- 预期错误：ERROR:  no partition of relation "range_parted" found for row

