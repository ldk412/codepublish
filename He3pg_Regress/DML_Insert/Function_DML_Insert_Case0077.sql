-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例77：测试列表分区表的键为 NULL ，插入数据到列表分区表，失败
CREATE TABLE lparted_nonullpart (a int, b char) PARTITION BY LIST (b);
CREATE TABLE lparted_nonullpart_a PARTITION OF lparted_nonullpart FOR VALUES IN ('a');

INSERT INTO lparted_nonullpart VALUES (1);
-- 预期错误：ERROR:  no partition of relation "lparted_nonullpart" found for row
DROP TABLE lparted_nonullpart;

