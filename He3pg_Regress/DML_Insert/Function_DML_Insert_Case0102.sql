-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例102：准备测试表和测试角色，成功
CREATE TABLE key_desc (a int, b int) PARTITION BY LIST ((a+0));
CREATE TABLE key_desc_1 PARTITION OF key_desc FOR VALUES IN (1) PARTITION BY RANGE (b);
CREATE USER regress_insert_other_user;

