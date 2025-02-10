-- @testpoint: Regress, Function, DML_Updatable_views, 测试视图中的表达式和重复列
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建包含表达式和重复列的视图; expect: 成功
CREATE VIEW rw_view16 AS SELECT a, b, a AS aa FROM base_tbl;

-- step3: 插入数据到视图; expect: 成功
INSERT INTO rw_view16 (a, b) VALUES (3, 'Row 3');

-- step4: 查询视图; expect: 插入成功
SELECT * FROM rw_view16;

-- 预期结果：
-- a  |  b      | aa
-- ----+---------+------
-- -2 | Row -2  | -2
-- -1 | Row -1  | -1
-- 0  | Row 0   | 0
-- 1  | Row 1   | 1
-- 2  | Row 2   | 2
-- 3  | Row 3   | 3

-- step5: 清理表和视图; expect: 成功
DROP VIEW rw_view16;
DROP TABLE base_tbl;