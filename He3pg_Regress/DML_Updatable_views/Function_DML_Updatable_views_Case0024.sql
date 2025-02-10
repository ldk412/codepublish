-- @testpoint: Regress, Function, DML_Updatable_views, 视图中带有 ORDER BY 子句
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int, b int);
INSERT INTO base_tbl VALUES (1, 2), (4, 5), (3, -3);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl ORDER BY a + b;

-- step3: 查询视图; expect: 成功
SELECT * FROM rw_view1;

-- step4: 插入数据到视图; expect: 成功
INSERT INTO rw_view1 VALUES (7, -8);

-- step5: 查询视图; expect: 插入的数据可见
SELECT * FROM rw_view1;

-- step6: 更新视图数据; expect: 成功
EXPLAIN (verbose, costs off) UPDATE rw_view1 SET b = b + 1 RETURNING *;
UPDATE rw_view1 SET b = b + 1 RETURNING *;

-- step7: 查询视图; expect: 更新的数据可见
SELECT * FROM rw_view1;

-- step8: 清理表和视图; expect: 成功
DROP TABLE base_tbl CASCADE;
