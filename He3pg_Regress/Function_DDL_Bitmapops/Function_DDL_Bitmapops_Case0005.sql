-- @testpoint: Regress, Function, DDL_Bitmapops
-- @owner: lidiankun

--测试用例5: 测试位图扫描在大表上的性能。预期结果：成功
--Step 1: 创建测试表并插入大量数据
CREATE TABLE bmscantest_large (a int, b int, t text);
INSERT INTO bmscantest_large
  SELECT (r%53), (r%59), 'foooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooo'
  FROM generate_series(1,700000) r;

--Step 2: 创建索引
CREATE INDEX i_bmtest_large_a ON bmscantest_large(a);
CREATE INDEX i_bmtest_large_b ON bmscantest_large(b);

--Step 3: 设置参数以确保使用位图扫描
set enable_indexscan=false;
set enable_seqscan=false;
set work_mem = 64;

--Step 4: 测试位图扫描在大表上的性能
SELECT count(*) FROM bmscantest_large WHERE a = 1 AND b = 1;
SELECT count(*) FROM bmscantest_large WHERE a = 1 OR b = 1;



