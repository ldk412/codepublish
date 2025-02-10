-- @testpoint: Regress, Function, DML_Updatable_views, 创建可更新的视图并测试
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建可更新的视图; expect: 成功
CREATE VIEW rw_view14 AS SELECT ctid, a, b FROM base_tbl;

-- step3: 插入数据到视图; expect: 成功
INSERT INTO rw_view14 (a, b) VALUES (3, 'Row 3');

-- step4: 查询表; expect: 插入成功
SELECT * FROM base_tbl;

-- 预期结果：
-- a  |  b
-- ----+---------
-- -2 | Row -2
-- -1 | Row -1
-- 0  | Row 0
-- 1  | Row 1
-- 2  | Row 2
-- 3  | Row 3

-- step5: 更新视图数据; expect: 成功
UPDATE rw_view14 SET b = 'ROW 3' WHERE a = 3;

-- step6: 查询表; expect: 更新成功
SELECT * FROM base_tbl;

-- 预期结果：
-- a  |  b
-- ----+---------
-- -2 | Row -2
-- -1 | Row -1
-- 0  | Row 0
-- 1  | Row 1
-- 2  | Row 2
-- 3  | ROW 3

-- step7: 删除视图数据; expect: 成功
DELETE FROM rw_view14 WHERE a = 3;

-- step8: 查询表; expect: 删除成功
SELECT * FROM base_tbl;

-- 预期结果：
-- a  |  b
-- ----+---------
-- -2 | Row -2
-- -1 | Row -1
-- 0  | Row 0
-- 1  | Row 1
-- 2  | Row 2

-- step9: 清理表和视图; expect: 成功
DROP VIEW rw_view14;
DROP TABLE base_tbl;