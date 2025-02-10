-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例18: 测试创建索引时指定填充因子和并发。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 创建索引并指定填充因子和并发
CREATE INDEX CONCURRENTLY idx_id6 ON test_table (id) WITH (fillfactor=70);


