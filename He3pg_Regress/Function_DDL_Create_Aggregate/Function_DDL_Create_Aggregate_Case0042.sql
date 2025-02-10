-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例42: 调用简单的聚合函数 newavg。预期结果：成功
--Step 1: 插入测试数据
CREATE TABLE test_data (value int);
INSERT INTO test_data (value) VALUES (1), (2), (3), (4), (5);

--Step 2: 调用聚合函数 newavg
SELECT newavg(value) FROM test_data;



