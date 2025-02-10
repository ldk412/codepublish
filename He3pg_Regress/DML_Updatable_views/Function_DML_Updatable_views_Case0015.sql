-- @testpoint: Regress, Function, DML_Updatable_views, 测试视图的并发操作
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl WHERE a > 0;

-- step3: 并发更新; expect: 成功
UPDATE rw_view1 SET b = 'Concurrent' WHERE a = 1;
UPDATE base_tbl SET b = 'Conflict' WHERE a = 1;

-- step4: 查询表; expect: 更新成功
SELECT * FROM base_tbl;
-- 预期结果：包含 a=1 的行的 b 更新为 'Conflict'

-- step5: 清理表和视图; expect: 成功
DROP VIEW rw_view1;
DROP TABLE base_tbl;