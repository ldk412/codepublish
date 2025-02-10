-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例1: 测试创建单列索引。预期结果：成功
--Step 1: 创建测试表
CREATE TABLE test_table (id int, name text);

--Step 2: 插入测试数据
INSERT INTO test_table (id, name) VALUES (1, 'Alice'), (2, 'Bob'), (3, 'Charlie');

--Step 3: 创建单列索引
CREATE INDEX idx_id ON test_table (id);



