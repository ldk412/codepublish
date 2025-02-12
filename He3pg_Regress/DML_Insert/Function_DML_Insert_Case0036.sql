-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例36：创建多级分区表并插入数据，成功
CREATE TABLE part_xx_yy PARTITION OF list_parted FOR VALUES IN ('xx', 'yy') PARTITION BY LIST (a);
CREATE TABLE part_xx_yy_p1 PARTITION OF part_xx_yy FOR VALUES IN ('xx');
CREATE TABLE part_xx_yy_defpart PARTITION OF part_xx_yy DEFAULT;
CREATE TABLE part_default PARTITION OF list_parted DEFAULT PARTITION BY RANGE (b);
CREATE TABLE part_default_p1 PARTITION OF part_default FOR VALUES FROM (20) TO (30);
CREATE TABLE part_default_p2 PARTITION OF part_default FOR VALUES FROM (30) TO (40);

