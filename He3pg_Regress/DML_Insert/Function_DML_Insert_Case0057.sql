-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例57：插入数据到哈希分区表，成功
INSERT INTO hash_parted VALUES (generate_series(1, 10));

