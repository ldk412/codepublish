-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例48: 调用支持序列化和反序列化的聚合函数 myavg。预期结果：成功
--Step 1: 插入测试数据
CREATE TABLE test_data5 (value numeric);
INSERT INTO test_data5 (value) VALUES (1.1), (2.2), (3.3);

--Step 2: 调用支持序列化和反序列化的聚合函数 myavg
SELECT myavg(value) FROM test_data5;


