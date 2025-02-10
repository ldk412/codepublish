-- @testpoint: Regress, Function, DML_Updatable_views, 带有子查询和 CHECK OPTION 的视图测试
-- @owner: sunhuiying 
-- step1: 创建表和参考表; expect: 成功
CREATE TEMP TABLE base_tbl (a int);
CREATE TEMP TABLE ref_tbl (a int PRIMARY KEY);
INSERT INTO ref_tbl SELECT * FROM generate_series(1, 10);

-- step2: 创建带有 `CHECK OPTION` 的视图; expect: 成功
CREATE VIEW rw_view1 AS
  SELECT * FROM base_tbl b
  WHERE EXISTS(SELECT 1 FROM ref_tbl r WHERE r.a = b.a)
  WITH CHECK OPTION;

-- step3: 测试插入和更新数据; expect: 成功
INSERT INTO rw_view1 VALUES (5); -- ok
INSERT INTO rw_view1 VALUES (15); -- should fail

UPDATE rw_view1 SET a = a + 5; -- ok
UPDATE rw_view1 SET a = a + 5; -- should fail

-- step4: 测试 `EXPLAIN`; expect: 成功
EXPLAIN (costs off) INSERT INTO rw_view1 VALUES (5);
EXPLAIN (costs off) UPDATE rw_view1 SET a = a + 5;

-- step5: 清理表、视图和参考表; expect: 成功
DROP VIEW rw_view1;
DROP TABLE base_tbl, ref_tbl CASCADE;