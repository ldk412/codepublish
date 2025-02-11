-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例34：插入数据到默认分区表，失败（违反分区约束）
INSERT INTO part_default VALUES ('aa', 2);
-- 预期错误：ERROR:  new row for relation "part_default" violates partition constraint

INSERT INTO part_default VALUES (null, 2);
-- 预期错误：ERROR:  new row for relation "part_default" violates partition constraint

