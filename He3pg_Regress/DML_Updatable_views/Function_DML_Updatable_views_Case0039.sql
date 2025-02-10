-- @testpoint: Regress, Function, DML_Updatable_views, 相关子查询的变量处理
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE t1 (a int, b text, c int);
INSERT INTO t1 VALUES (1, 'one', 10);

CREATE TEMP TABLE t2 (cc int);
INSERT INTO t2 VALUES (10), (20);

-- step2: 创建安全屏障视图; expect: 成功
CREATE VIEW v1 WITH (security_barrier = true) AS
  SELECT * FROM t1 WHERE (a > 0)
  WITH CHECK OPTION;

-- step3: 创建嵌套安全屏障视图; expect: 成功
CREATE VIEW v2 WITH (security_barrier = true) AS
  SELECT * FROM v1 WHERE EXISTS (SELECT 1 FROM t2 WHERE t2.cc = v1.c)
  WITH CHECK OPTION;

-- step4: 测试插入数据; expect: 成功
INSERT INTO v2 VALUES (2, 'two', 20); -- ok
INSERT INTO v2 VALUES (-2, 'minus two', 20); -- not allowed
INSERT INTO v2 VALUES (3, 'three', 30); -- not allowed

-- step5: 测试更新数据; expect: 成功
UPDATE v2 SET b = 'ONE' WHERE a = 1; -- ok
UPDATE v2 SET a = -1 WHERE a = 1; -- not allowed
UPDATE v2 SET c = 30 WHERE a = 1; -- not allowed

-- step6: 测试删除数据; expect: 成功
DELETE FROM v2 WHERE a = 2; -- ok
SELECT * FROM v2;

-- step7: 清理表和视图; expect: 成功
DROP VIEW v2;
DROP VIEW v1;
DROP TABLE t2;
DROP TABLE t1;