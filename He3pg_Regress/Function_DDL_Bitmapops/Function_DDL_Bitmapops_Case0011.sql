-- @testpoint: Regress, Function, DDL_Bitmapops
-- @owner: Lidiankun

--测试用例11: 测试位图扫描在临时表中的行为。预期结果：成功
--Step 1: 创建临时表并插入数据
CREATE TEMP TABLE bmscantest_temp (a int, b int, t text);
INSERT INTO bmscantest_temp
  SELECT (r%53), (r%59), 'foooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooo'
  FROM generate_series(1,70000) r;

--Step 2: 创建索引
CREATE INDEX i_bmtest_temp_a ON bmscantest_temp(a);
CREATE INDEX i_bmtest_temp_b ON bmscantest_temp(b);

--Step 3: 设置参数以确保使用位图扫描
set enable_indexscan=false;
set enable_seqscan=false;
set work_mem = 64;

--Step 4: 测试位图扫描在临时表中的行为
SELECT count(*) FROM bmscantest_temp WHERE a = 1 AND b = 1;
SELECT count(*) FROM bmscantest_temp WHERE a = 1 OR b = 1;




