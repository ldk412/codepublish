-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例4: 测试创建唯一索引（重复数据）。预期结果：失败
--Step 1: 插入重复数据
--INSERT INTO test_table (id, name) VALUES (1, 'Alice');

--Step 2: 尝试创建唯一索引
--CREATE UNIQUE INDEX idx_unique_id ON test_table (id);



