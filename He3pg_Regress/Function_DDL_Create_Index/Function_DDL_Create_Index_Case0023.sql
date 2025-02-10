-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例23: 测试多列函数索引的 EXPLAIN 分析。预期结果：成功
--Step 1: 使用测试用例22中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例22中的表）

--Step 2: 使用 EXPLAIN 分析查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM test_table WHERE lower(name) = 'alice' AND id = 1;




