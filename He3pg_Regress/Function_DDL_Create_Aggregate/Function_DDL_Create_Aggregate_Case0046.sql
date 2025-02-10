-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例46: 调用有序集合聚合函数 aggfstr。预期结果：成功
--Step 1: 插入测试数据
CREATE TABLE test_data3 (value1 int, value2 int, value3 text);
INSERT INTO test_data3 (value1, value2, value3) VALUES (1, 2, 'a'), (3, 4, 'b'), (5, 6, 'c');

--Step 2: 调用有序集合聚合函数 aggfstr
SELECT aggfstr(value1, value2, value3) FROM test_data3;



