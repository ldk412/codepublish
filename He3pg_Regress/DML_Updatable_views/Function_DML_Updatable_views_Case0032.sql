-- @testpoint: Regress, Function, DML_Updatable_views, 带有数组和标量操作的 CHECK OPTION 测试
-- @owner: sunhuiying 
-- step1: 创建表; expect: 成功
CREATE TEMP TABLE base_tbl (a int, b int[]);

-- step2: 创建带有 `CHECK OPTION` 的视图; expect: 成功
CREATE VIEW rw_view1 AS SELECT * FROM base_tbl WHERE a = ANY (b)
  WITH CHECK OPTION;

-- step3: 测试插入和更新数据; expect: 成功
INSERT INTO rw_view1 VALUES (1, ARRAY[1, 2, 3]); -- ok
INSERT INTO rw_view1 VALUES (10, ARRAY[4, 5]); -- should fail

UPDATE rw_view1 SET b[2] = -b[2] WHERE a = 1; -- ok
UPDATE rw_view1 SET b[1] = -b[1] WHERE a = 1; -- should fail

-- step4: 测试预定义语句; expect: 成功
PREPARE ins(int, int[]) AS INSERT INTO rw_view1 VALUES($1, $2);
EXECUTE ins(2, ARRAY[1, 2, 3]); -- ok
EXECUTE ins(10, ARRAY[4, 5]); -- should fail
DEALLOCATE PREPARE ins;

-- step5: 清理表和视图; expect: 成功
DROP VIEW rw_view1;
DROP TABLE base_tbl CASCADE;