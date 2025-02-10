-- @testpoint: Regress, Function, DML_Updatable_views, 创建只读视图
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建只读视图; expect: 成功
CREATE VIEW ro_view1 AS SELECT DISTINCT a, b FROM base_tbl;

-- step3: 查询视图; expect: 成功
SELECT * FROM ro_view1;

-- 预期结果：
-- a  |  b
-- ----+---------
-- -2 | Row -2
-- -1 | Row -1
-- 0  | Row 0
-- 1  | Row 1
-- 2  | Row 2

-- step4: 尝试更新视图; expect: 报错（只读视图）
UPDATE ro_view1 SET a = a + 1;

-- 预期错误：无法更新只读视图
-- ERROR:  cannot update view "ro_view1"

-- step5: 清理表和视图; expect: 成功
DROP VIEW ro_view1;
DROP TABLE base_tbl;