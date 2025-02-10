-- @testpoint: Regress, Function, DML_Updatable_views, 测试视图的更新操作
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建可更新的视图; expect: 成功
CREATE VIEW rw_view15 AS SELECT a, b FROM base_tbl;

-- step3: 测试更新; expect: 成功
UPDATE rw_view15 SET b = 'UPDATED' WHERE a = 1;

-- step4: 查询表; expect: 更新成功
SELECT * FROM base_tbl;

-- 预期结果：
-- a  |  b
-- ----+---------
-- -2 | Row -2
-- -1 | Row -1
-- 0  | Row 0
-- 1  | UPDATED
-- 2  | Row 2

-- step5: 清理表和视图; expect: 成功
DROP VIEW rw_view15;
DROP TABLE base_tbl;