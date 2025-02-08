-- @testpoint: Regress, Function, DDL_Bitmapops
-- @owner: Lidiankun

--测试用例2: 测试位图 OR 操作。预期结果：成功
--Step 1: 使用相同的测试表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 测试位图 OR 操作
SELECT count(*) FROM bmscantest WHERE a = 1 OR b = 1;




