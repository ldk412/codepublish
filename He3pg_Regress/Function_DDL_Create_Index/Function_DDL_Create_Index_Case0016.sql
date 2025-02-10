-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例16: 测试创建索引时指定填充因子和排序规则。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 创建索引并指定填充因子和排序规则
CREATE INDEX idx_name4 ON test_table (name COLLATE "C") WITH (fillfactor=70);



