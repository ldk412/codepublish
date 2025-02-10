-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例19: 测试聚合函数的删除。预期结果：成功
--Step 1: 删除一个聚合函数
DROP AGGREGATE myavg (numeric);



