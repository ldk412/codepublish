-- @testpoint: Regress, Function, DDL_Bitmapops
-- @owner: Lidiankun

--测试用例4: 测试位图扫描在不同数据分布下的行为。预期结果：成功
--Step 1: 创建测试表并插入数据
--（使用测试用例1中的表和数据）

--Step 2: 设置参数以确保使用位图扫描
set enable_indexscan=false;
set enable_seqscan=false;
set work_mem = 64;

--Step 3: 测试位图扫描在不同数据分布下的行为
-- 测试 a 和 b 的不同取值组合
SELECT count(*) FROM bmscantest WHERE a = 2 AND b = 2;
SELECT count(*) FROM bmscantest WHERE a = 3 OR b = 3;




