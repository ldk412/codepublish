-- @testpoint: Regress, Function, DML_Updatable_views, 测试视图的表相关列
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建包含表相关列的视图; expect: 成功
CREATE VIEW rw_view15 AS SELECT a, upper(b) AS upper_b FROM base_tbl;

-- step3: 插入数据到视图; expect: 成功
INSERT INTO rw_view15 (a) VALUES (3); -- 使用默认值

-- step4: 查询视图; expect: 插入成功
SELECT * FROM rw_view15;

-- 预期结果：
-- a  | upper_b
-- ----+---------
-- -2 | ROW -2
-- -1 | ROW -1
-- 0  | ROW 0
-- 1  | ROW 1
-- 2  | ROW 2
-- 3  | UNSPECIFIED

-- step5: 清理表和视图; expect: 成功
DROP VIEW rw_view15;
DROP TABLE base_tbl;