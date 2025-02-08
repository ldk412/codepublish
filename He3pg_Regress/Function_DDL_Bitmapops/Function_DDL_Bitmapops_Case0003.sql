-- @testpoint: Regress, Function, DDL_Bitmapops
-- @owner: Lidiankun

--测试用例3: 测试位图扫描的性能优化。预期结果：成功
--Step 1: 创建测试表并插入数据
--（使用测试用例1中的表和数据）

--Step 2: 设置参数以确保使用位图扫描
set enable_indexscan=false;
set enable_seqscan=false;
set work_mem = 64;

--Step 3: 测试位图扫描的性能优化
-- 测试不同大小的 work_mem 对位图扫描性能的影响
set work_mem = 128;
SELECT count(*) FROM bmscantest WHERE a = 1 AND b = 1;

set work_mem = 256;
SELECT count(*) FROM bmscantest WHERE a = 1 OR b = 1;




