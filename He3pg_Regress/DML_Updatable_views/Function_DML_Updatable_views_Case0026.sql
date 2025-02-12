-- @testpoint: Regress, Function, DML_Updatable_views, 视图中可更新和不可更新列的处理
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl(a float);
INSERT INTO base_tbl SELECT i / 10.0 FROM generate_series(1, 10) g(i);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS
  SELECT ctid, sin(a) s, a, cos(a) c
  FROM base_tbl
  WHERE a != 0
  ORDER BY abs(a);

-- step3: 测试插入和更新操作; expect: 成功
INSERT INTO rw_view1 VALUES (null, null, 1.1, null); -- should fail
INSERT INTO rw_view1 (s, c, a) VALUES (null, null, 1.1); -- should fail
INSERT INTO rw_view1 (a) VALUES (1.1) RETURNING a, s, c; -- OK
UPDATE rw_view1 SET s = s WHERE a = 1.1; -- should fail
UPDATE rw_view1 SET a = 1.05 WHERE a = 1.1 RETURNING s; -- OK
DELETE FROM rw_view1 WHERE a = 1.05; -- OK

-- step4: 创建另一个视图; expect: 成功
CREATE VIEW rw_view2 AS
  SELECT s, c, s / c t, a base_a, ctid
  FROM rw_view1;

-- step5: 测试插入和更新操作; expect: 成功
INSERT INTO rw_view2 VALUES (null, null, null, 1.1, null); -- should fail
INSERT INTO rw_view2(s, c, base_a) VALUES (null, null, 1.1); -- should fail
INSERT INTO rw_view2(base_a) VALUES (1.1) RETURNING t; -- OK
UPDATE rw_view2 SET s = s WHERE base_a = 1.1; -- should fail
UPDATE rw_view2 SET t = t WHERE base_a = 1.1; -- should fail
UPDATE rw_view2 SET base_a = 1.05 WHERE base_a = 1.1; -- OK
DELETE FROM rw_view2 WHERE base_a = 1.05 RETURNING base_a, s, c, t; -- OK

-- step6: 创建第三个视图; expect: 成功
CREATE VIEW rw_view3 AS
  SELECT s, c, s / c t, ctid
  FROM rw_view1;

-- step7: 测试插入和更新操作; expect: 成功
INSERT INTO rw_view3 VALUES (null, null, null, null); -- should fail
INSERT INTO rw_view3(s) VALUES (null); -- should fail
UPDATE rw_view3 SET s = s; -- should fail
DELETE FROM rw_view3 WHERE s = sin(0.1); -- should be OK

-- step8: 查询表; expect: 成功
SELECT * FROM base_tbl ORDER BY a;

-- step9: 清理表和视图; expect: 成功
DROP TABLE base_tbl CASCADE;
