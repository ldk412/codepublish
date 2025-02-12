-- @testpoint: Regress, Function, DML_Updatable_views, 带有 WITH CHECK OPTION 的视图测试
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int, b int DEFAULT 10);
INSERT INTO base_tbl VALUES (1, 2), (2, 3), (1, -1);

-- step2: 创建带有 `LOCAL CHECK OPTION` 的视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl WHERE a < b
  WITH LOCAL CHECK OPTION;

-- step3: 测试插入和更新数据; expect: 成功
INSERT INTO rw_view1 VALUES (3, 4); -- ok
INSERT INTO rw_view1 VALUES (4, 3); -- should fail
INSERT INTO rw_view1 VALUES (5, null); -- should fail
UPDATE rw_view1 SET b = 5 WHERE a = 3; -- ok
UPDATE rw_view1 SET b = -5 WHERE a = 3; -- should fail
INSERT INTO rw_view1(a) VALUES (9); -- ok
INSERT INTO rw_view1(a) VALUES (10); -- should fail

-- 预期结果：只有满足条件的数据才能插入和更新

-- step4: 查询表; expect: 插入和更新的数据可见
SELECT * FROM base_tbl;

-- step5: 清理表和视图; expect: 成功
DROP VIEW rw_view1;
DROP TABLE base_tbl CASCADE;