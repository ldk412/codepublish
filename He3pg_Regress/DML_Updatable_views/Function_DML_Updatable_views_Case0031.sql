-- @testpoint: Regress, Function, DML_Updatable_views, 不带本地视图条件的 CHECK OPTION 测试
-- @owner: sunhuiying 
-- step1: 创建表; expect: 成功
CREATE TEMP TABLE base_tbl (a int);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl WITH CHECK OPTION;
CREATE VIEW rw_view2 AS SELECT * FROM rw_view1 WHERE a > 0;
CREATE VIEW rw_view3 AS SELECT * FROM rw_view2 WITH CHECK OPTION;

-- step3: 测试插入数据到视图; expect: 成功
INSERT INTO rw_view1 VALUES (-1); -- ok
INSERT INTO rw_view1 VALUES (1); -- ok
INSERT INTO rw_view2 VALUES (-2); -- ok, but not in view
INSERT INTO rw_view2 VALUES (2); -- ok
INSERT INTO rw_view3 VALUES (-3); -- should fail
INSERT INTO rw_view3 VALUES (3); -- ok

-- 预期结果：每个视图的 `CHECK OPTION` 影响插入和更新操作

-- step4: 查询信息模式; expect: 成功
SELECT * FROM information_schema.views WHERE table_name LIKE E'rw\\_view_' ORDER BY table_name;

-- step5: 清理表和视图; expect: 成功
--DROP VIEW rw_view1;
--DROP VIEW rw_view2;
DROP VIEW rw_view3;
DROP TABLE base_tbl CASCADE;