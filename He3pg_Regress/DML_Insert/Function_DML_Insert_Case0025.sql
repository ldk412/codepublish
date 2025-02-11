-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例25：插入数据到分区表，失败（违反分区约束）
INSERT INTO part1 VALUES ('a', 11);
-- 预期错误：ERROR:  new row for relation "part1" violates partition constraint

INSERT INTO part1 VALUES ('b', 1);
-- 预期错误：ERROR:  new row for relation "part1" violates partition constraint

INSERT INTO part4 VALUES ('b', 21);
-- 预期错误：ERROR:  new row for relation "part4" violates partition constraint

INSERT INTO part4 VALUES ('a', 10);
-- 预期错误：ERROR:  new row for relation "part4" violates partition constraint

