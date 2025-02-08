-- @testpoint: Regress, Function, DDL_Bitmapops
-- @owner: Lidiankun

--测试用例10: 测试位图扫描在分区表中的行为。预期结果：成功
--Step 1: 创建分区表并插入数据
CREATE TABLE bmscantest_part (a int, b int, t text) PARTITION BY RANGE (a);
CREATE TABLE bmscantest_part_0_10 PARTITION OF bmscantest_part FOR VALUES FROM (0) TO (10);
CREATE TABLE bmscantest_part_10_20 PARTITION OF bmscantest_part FOR VALUES FROM (10) TO (20);
INSERT INTO bmscantest_part
SELECT (r%53), (r%59), 'foooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooo'
FROM generate_series(1,70000) r
WHERE (r%53) < 20;

--Step 2: 创建索引
CREATE INDEX i_bmtest_part_a ON bmscantest_part(a);
CREATE INDEX i_bmtest_part_b ON bmscantest_part(b);

--Step 3: 设置参数以确保使用位图扫描
set enable_indexscan=false;
set enable_seqscan=false;
set work_mem = 64;

--Step 4: 测试位图扫描在分区表中的行为
SELECT count(*) FROM bmscantest_part WHERE a = 1 AND b = 1;
SELECT count(*) FROM bmscantest_part WHERE a = 1 OR b = 1;




