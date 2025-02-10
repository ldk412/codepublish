-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例10: 测试创建多个索引。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 创建多个索引
CREATE INDEX idx_id1 ON test_table (id);
CREATE INDEX idx_name1 ON test_table (name);

