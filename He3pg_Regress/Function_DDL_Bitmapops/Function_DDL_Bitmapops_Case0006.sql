-- @testpoint: Regress, Function, DDL_Bitmapops
-- @owner: Lidiankun

--测试用例6: 测试位图扫描在小表上的性能。预期结果：成功
--Step 1: 创建测试表并插入少量数据
CREATE TABLE bmscantest_small (a int, b int, t text);
INSERT INTO bmscantest_small
  SELECT (r%53), (r%59), 'foooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooo'
  FROM generate_series(1,7000) r;

--Step 2: 创建索引
CREATE INDEX i_bmtest_small_a ON bmscantest_small(a);
CREATE INDEX i_bmtest_small_b ON bmscantest_small(b);

--Step 3: 设置参数以确保使用位图扫描
set enable_indexscan=false;
set enable_seqscan=false;
set work_mem = 64;

--Step 4: 测试位图扫描在小表上的性能
SELECT count(*) FROM bmscantest_small WHERE a = 1 AND b = 1;
SELECT count(*) FROM bmscantest_small WHERE a = 1 OR b = 1;



