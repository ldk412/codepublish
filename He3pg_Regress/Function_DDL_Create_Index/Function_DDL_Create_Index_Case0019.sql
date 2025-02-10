-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例19: 测试使用 EXPLAIN 分析索引查询。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 创建索引
DROP INDEX IF EXISTS idx_id;
CREATE INDEX idx_id ON test_table (id);

--Step 3: 使用 EXPLAIN 分析查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM test_table WHERE id = 1;



