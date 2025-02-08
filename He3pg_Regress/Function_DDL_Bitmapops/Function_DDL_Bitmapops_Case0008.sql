-- @testpoint: Regress, Function, DDL_Bitmapops
-- @owner: Lidiankun

--测试用例8: 测试位图扫描在多列索引下的行为。预期结果：成功
--Step 1: 创建测试表并插入数据
--（使用测试用例1中的表和数据）

--Step 2: 创建多列索引
CREATE INDEX i_bmtest_a_b ON bmscantest(a, b);

--Step 3: 设置参数以确保使用位图扫描
set enable_indexscan=false;
set enable_seqscan=false;
set work_mem = 64;

--Step 4: 测试位图扫描在多列索引下的行为
SELECT count(*) FROM bmscantest WHERE a = 1 AND b = 1;
SELECT count(*) FROM bmscantest WHERE a = 1 OR b = 1;




