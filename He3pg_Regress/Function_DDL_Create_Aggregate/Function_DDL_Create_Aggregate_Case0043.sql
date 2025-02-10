-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例43: 调用零参数聚合函数 newcnt。预期结果：成功
--Step 1: 使用测试用例51中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例42中的表）

--Step 2: 调用零参数聚合函数 newcnt
SELECT newcnt(*) FROM test_data;



