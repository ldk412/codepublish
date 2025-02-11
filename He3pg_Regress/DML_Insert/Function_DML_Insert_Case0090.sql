-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例90：创建默认分区并插入数据，成功
CREATE TABLE mlparted_defd PARTITION OF mlparted_def DEFAULT;
INSERT INTO mlparted VALUES (70, 100);

