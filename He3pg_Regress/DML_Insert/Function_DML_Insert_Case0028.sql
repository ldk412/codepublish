-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例28：插入数据到列表分区表，失败（违反分区约束）
INSERT INTO part_aa_bb VALUES ('cc', 1);
-- 预期错误：ERROR:  new row for relation "part_aa_bb" violates partition constraint

INSERT INTO part_aa_bb VALUES ('AAa', 1);
-- 预期错误：ERROR:  new row for relation "part_aa_bb" violates partition constraint

INSERT INTO part_aa_bb VALUES (null);
-- 预期错误：ERROR:  new row for relation "part_aa_bb" violates partition constraint

