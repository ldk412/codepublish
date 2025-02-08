-- @testpoint: Regress, Function, DDL_Bitmapops
-- @owner: Lidiankun

--测试用例15: 测试位图扫描在连接查询中的行为。预期结果：成功
--Step 1: 创建测试表并插入数据
--（使用测试用例1中的表和数据）

--Step 2: 创建另一个测试表并插入数据
CREATE TABLE bmscantest2 (a int, b int, t text);
INSERT INTO bmscantest2
  SELECT (r%53), (r%59), 'foooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooo'
  FROM generate_series(1,70000) r;

--Step 3: 创建索引
CREATE INDEX i_bmtest2_a ON bmscantest2(a);
CREATE INDEX i_bmtest2_b ON bmscantest2(b);

--Step 4: 设置参数以确保使用位图扫描
set enable_indexscan=false;
set enable_seqscan=false;
set work_mem = 64;

--Step 5: 测试位图扫描在连接查询中的行为
SELECT count(*) FROM bmscantest JOIN bmscantest2 ON bmscantest.a = bmscantest2.a WHERE bmscantest.a = 1 AND bmscantest2.b = 1;



