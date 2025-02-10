-- @testpoint: Regress, Function, DML_Updatable_views, 测试视图上顶级的视图
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT b AS bb, a AS aa FROM base_tbl WHERE a > 0;
CREATE VIEW rw_view2 AS SELECT aa AS aaa, bb AS bbb FROM rw_view1 WHERE aa < 10;

-- step3: 插入数据到视图; expect: 插入成功
INSERT INTO rw_view2 (aaa, bbb) VALUES (3, 'Row 3');

-- step4: 查询视图; expect: 插入的数据可见
SELECT * FROM rw_view2;
-- 预期结果：包含 aaa=3 的行

-- step5: 更新视图数据; expect: 更新成功
UPDATE rw_view2 SET bbb = 'Updated' WHERE aaa = 3;

-- step6: 清理表和视图; expect: 成功
DROP VIEW rw_view2;
DROP VIEW rw_view1;
DROP TABLE base_tbl;