-- @testpoint: Regress, Function, DML_Updatable_views, 创建带有主键的表并插入数据
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- 预期结果：插入成功，表包含以下数据
-- a  |  b
-- ----+---------
-- -2 | Row -2
-- -1 | Row -1
-- 0  | Row 0
-- 1  | Row 1
-- 2  | Row 2

-- step2: 清理表; expect: 成功
DROP TABLE base_tbl;