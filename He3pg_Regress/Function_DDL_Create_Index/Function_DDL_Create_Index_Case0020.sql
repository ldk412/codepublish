-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例20: 测试函数索引。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 创建函数索引
CREATE INDEX idx_lower_name ON test_table (lower(name));

--Step 3: 查询使用函数索引
SELECT * FROM test_table WHERE lower(name) = 'alice';



