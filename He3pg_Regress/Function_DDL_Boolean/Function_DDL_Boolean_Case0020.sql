-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例20: 测试布尔值在视图中的使用。预期结果：成功
--Step 1: 创建一个表并插入布尔值
CREATE TABLE test_view_table (b bool);
INSERT INTO test_view_table (b) VALUES (true), (false);

--Step 2: 创建一个视图，使用布尔值逻辑
CREATE VIEW test_view AS SELECT b, CASE WHEN b THEN 'true' ELSE 'false' END AS result FROM test_view_table;

--Step 3: 查询视图
SELECT * FROM test_view;



