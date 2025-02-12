-- @testpoint: Regress, Function, DML_Updatable_views, 带有 WITH CASCADE CHECK OPTION 的视图测试
-- @owner: sunhuiying
-- step1: 创建表; expect: 成功
CREATE TEMP TABLE base_tbl (a int);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl WHERE a > 0;
CREATE VIEW rw_view2 AS SELECT * FROM rw_view1 WHERE a < 10
  WITH CHECK OPTION;

-- step3: 测试插入数据到视图; expect: 成功
INSERT INTO rw_view2 VALUES (-5); -- should fail
INSERT INTO rw_view2 VALUES (5); -- ok
INSERT INTO rw_view2 VALUES (15); -- should fail

-- 预期结果：只允许插入满足条件的数据

-- step4: 测试更新数据到视图; expect: 成功
UPDATE rw_view2 SET a = a - 10; -- should fail
UPDATE rw_view2 SET a = a + 10; -- should fail

-- step5: 修改视图 `CHECK OPTION`; expect: 成功
CREATE OR REPLACE VIEW rw_view2 AS SELECT * FROM rw_view1 WHERE a < 10
  WITH LOCAL CHECK OPTION;

-- step6: 测试插入数据到视图; expect: 成功
INSERT INTO rw_view2 VALUES (-10); -- ok, but not in view
INSERT INTO rw_view2 VALUES (20); -- should fail

-- step7: 重置视图 `CHECK OPTION`; expect: 成功
ALTER VIEW rw_view2 RESET (check_option);

-- step8: 测试插入数据到视图; expect: 成功
INSERT INTO rw_view2 VALUES (30); -- ok, but not in view

-- step9: 查询表; expect: 插入的数据可见
SELECT * FROM base_tbl;

-- step10: 清理表和视图; expect: 成功
--DROP VIEW rw_view1;
DROP VIEW rw_view2;
DROP TABLE base_tbl CASCADE;