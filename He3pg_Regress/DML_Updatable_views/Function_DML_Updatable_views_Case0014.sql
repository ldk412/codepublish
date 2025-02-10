-- @testpoint: Regress, Function, DML_Updatable_views, 测试视图的 EXPLAIN 输出
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl WHERE a > 0;

-- step3: 查看 EXPLAIN 输出; expect: 成功
EXPLAIN (costs off) UPDATE rw_view1 SET a = 5 WHERE a = 4;
EXPLAIN (costs off) DELETE FROM rw_view1 WHERE a = 5;

-- 预期结果：显示查询计划

-- step4: 清理表和视图; expect: 成功
DROP VIEW rw_view1;
DROP TABLE base_tbl;