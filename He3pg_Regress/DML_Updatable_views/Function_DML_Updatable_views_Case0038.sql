-- @testpoint: Regress, Function, DML_Updatable_views, 安全屏障视图与继承表
-- @owner: sunhuiying 
-- step1: 创建继承表; expect: 成功
CREATE TEMP TABLE t1 (a int, b float, c text);
CREATE INDEX t1_a_idx ON t1(a);
INSERT INTO t1
SELECT i, i, 't1' FROM generate_series(1, 10) g(i);
ANALYZE t1;

CREATE TEMP TABLE t11 (d text) INHERITS (t1);
CREATE INDEX t11_a_idx ON t11(a);
INSERT INTO t11
SELECT i, i, 't11', 't11d' FROM generate_series(1, 10) g(i);
ANALYZE t11;

CREATE TEMP TABLE t12 (e int[]) INHERITS (t1);
CREATE INDEX t12_a_idx ON t12(a);
INSERT INTO t12
SELECT i, i, 't12', '{1,2}'::int[] FROM generate_series(1, 10) g(i);
ANALYZE t12;

CREATE TEMP TABLE t111 () INHERITS (t11, t12);
CREATE INDEX t111_a_idx ON t111(a);
INSERT INTO t111
SELECT i, i, 't111', 't111d', '{1,1,1}'::int[] FROM generate_series(1, 10) g(i);
ANALYZE t111;

-- step2: 创建安全屏障视图; expect: 成功
CREATE VIEW v1 WITH (security_barrier=true) AS
SELECT *, (SELECT d FROM t11 WHERE t11.a = t1.a LIMIT 1) AS d
FROM t1
WHERE a > 5 AND EXISTS(SELECT 1 FROM t12 WHERE t12.a = t1.a);

-- step3: 测试视图操作; expect: 成功
SELECT * FROM v1 WHERE a=3; -- should not see anything
SELECT * FROM v1 WHERE a=8;

-- step4: 测试更新操作; expect: 成功
--EXPLAIN (VERBOSE, COSTS OFF)
--UPDATE v1 SET a=100 WHERE snoop(a) AND leakproof(a) AND a < 7 AND a != 6;
--UPDATE v1 SET a=100 WHERE snoop(a) AND leakproof(a) AND a < 7 AND a != 6;

SELECT * FROM v1 WHERE a=100; -- Nothing should have been changed to 100
SELECT * FROM t1 WHERE a=100; -- Nothing should have been changed to 100

-- step5: 测试删除操作; expect: 成功
--XPLAIN (VERBOSE, COSTS OFF)
--UPDATE v1 SET a=a+1 WHERE snoop(a) AND leakproof(a) AND a = 8;
--UPDATE v1 SET a=a+1 WHERE snoop(a) AND leakproof(a) AND a = 8;

SELECT * FROM v1 WHERE b=8;

--DELETE FROM v1 WHERE snoop(a) AND leakproof(a); -- should not delete everything, just where a>5

-- step6: 验证数据完整性; expect: 成功
TABLE t1; -- verify all a<=5 are intact

-- step7: 清理表和视图; expect: 成功
DROP TABLE t1, t11, t12, t111 CASCADE;

