-- @testpoint: Regress, Function, DML_Updatable_views, 创建并使用简单可更新视图
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建可更新视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl WHERE a > 0;

-- step3: 查询视图信息; expect: 视图可插入
SELECT table_name, is_insertable_into
FROM information_schema.tables
WHERE table_name = 'rw_view1';
-- 预期结果：rw_view1 | YES

-- step4: 插入数据到视图; expect: 插入成功
INSERT INTO rw_view1 VALUES (3, 'Row 3');

-- step5: 查询表; expect: 插入的数据可见
SELECT * FROM base_tbl;
-- 预期结果：包含 a=3 的行

-- step6: 清理表和视图; expect: 成功
DROP VIEW rw_view1;
DROP TABLE base_tbl;