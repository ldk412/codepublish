-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例33：创建默认分区表并插入数据，成功
DROP TABLE IF EXISTS part_default;
CREATE TABLE part_default PARTITION OF list_parted DEFAULT;

