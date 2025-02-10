-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例45: 调用多参数聚合函数 sum2。预期结果：成功
--Step 1: 插入测试数据
CREATE TABLE test_data2 (value1 int, value2 int);
INSERT INTO test_data2 (value1, value2) VALUES (1, 2), (3, 4), (5, 6);

--Step 2: 调用多参数聚合函数 sum2
SELECT sum2(value1, value2) FROM test_data2;



