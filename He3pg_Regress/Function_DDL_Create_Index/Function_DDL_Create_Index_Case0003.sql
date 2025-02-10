-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例3: 测试创建唯一索引。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 创建唯一索引
CREATE UNIQUE INDEX idx_unique_id ON test_table (id);



