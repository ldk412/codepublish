-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例64：测试默认分区作为第一个分区时接受任何值，包括 NULL，成功
CREATE TABLE list_parted (a int) PARTITION BY LIST (a);
CREATE TABLE part_default PARTITION OF list_parted DEFAULT;

INSERT INTO part_default VALUES (NULL);
INSERT INTO part_default VALUES (1);
INSERT INTO part_default VALUES (-1);

