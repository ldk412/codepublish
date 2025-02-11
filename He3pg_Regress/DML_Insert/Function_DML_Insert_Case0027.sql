-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例27：创建列表分区表并插入数据，成功
DROP TABLE IF EXISTS list_parted;
CREATE TABLE list_parted (
    a text,
    b int
) PARTITION BY LIST (lower(a));

CREATE TABLE part_aa_bb PARTITION OF list_parted FOR VALUES IN ('aa', 'bb');
CREATE TABLE part_cc_dd PARTITION OF list_parted FOR VALUES IN ('cc', 'dd');
CREATE TABLE part_null PARTITION OF list_parted FOR VALUES IN (null);

