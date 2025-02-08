-- @testpoint: Regress, Function, DDL_Bitmapops
-- @owner: lidiankun

--测试用例20: 测试位图扫描在子查询中的NULL处理。预期结果：成功
--Step 1: 创建测试表并插入数据
--（使用测试用例1中的表和数据）

--Step 2: 设置参数以确保使用位图扫描
set enable_indexscan=false;
set enable_seqscan=false;
set work_mem = 64;

--Step 3: 测试位图扫描在子查询中的NULL处理
SELECT count(*) FROM bmscantest WHERE a = 1 AND b = (SELECT b FROM bmscantest WHERE a = 1 LIMIT 1);
SELECT count(*) FROM bmscantest WHERE a = 1 AND b IS NULL;


