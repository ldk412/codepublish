-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例22：创建分区表并插入数据，成功
DROP TABLE IF EXISTS range_parted;
CREATE TABLE range_parted (
    a text,
    b int
) PARTITION BY RANGE (a, (b+0));

