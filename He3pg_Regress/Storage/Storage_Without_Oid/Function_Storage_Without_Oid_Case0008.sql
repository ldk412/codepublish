-- @testpoint: Regress, Function, Storage_Without_Oid
-- @owner: huangwei
-- 创建表并插入数据（CREATE TABLE AS），预期成功
CREATE TABLE create_table_test3 AS
SELECT a + b AS c1, a - b AS c2 FROM create_table_test;
SELECT count(oid) FROM create_table_test3;  -- 预期失败