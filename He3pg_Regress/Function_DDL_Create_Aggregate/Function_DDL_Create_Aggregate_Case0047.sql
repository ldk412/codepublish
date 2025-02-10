-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例47: 调用有序集合聚合函数 test_percentile_disc。预期结果：成功
--Step 1: 插入测试数据
CREATE TABLE test_data4 (value float8);
INSERT INTO test_data4 (value) VALUES (1.1), (2.2), (3.3), (4.4), (5.5);

--Step 2: 调用有序集合聚合函数 test_percentile_disc
SELECT test_percentile_disc(0.5) WITHIN GROUP (ORDER BY value) FROM test_data4;


