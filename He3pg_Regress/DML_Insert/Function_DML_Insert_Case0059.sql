-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例59：直接插入数据到哈希分区表，失败（违反分区约束）
INSERT INTO hpart0 VALUES (11);
-- 预期错误：ERROR:  new row for relation "hpart0" violates partition constraint

