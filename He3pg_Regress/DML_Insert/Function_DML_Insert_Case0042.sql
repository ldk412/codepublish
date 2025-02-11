-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例42：创建默认分区表并插入数据，成功
CREATE TABLE part_def PARTITION OF range_parted DEFAULT;

