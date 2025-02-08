-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang

-- 检查表达式索引约束是否可以下推到 UNION 或 UNION ALL，预期成功
drop table if exists t1;
CREATE TEMP TABLE t1 (a text, b text);
CREATE INDEX t1_ab_idx ON t1 ((a || b));
drop table if exists t2;
CREATE TEMP TABLE t2 (ab text PRIMARY KEY);
INSERT INTO t1 VALUES ('a', 'b'), ('x', 'y');
INSERT INTO t2 VALUES ('ab'), ('xy');

SET enable_seqscan = OFF;
SET enable_indexscan = ON;
SET enable_bitmapscan = OFF;

EXPLAIN (COSTS OFF)
SELECT * FROM
(SELECT a || b AS ab FROM t1
UNION ALL
SELECT * FROM t2) t
WHERE ab = 'ab';

EXPLAIN (COSTS OFF)
SELECT * FROM
(SELECT a || b AS ab FROM t1
UNION
SELECT * FROM t2) t
WHERE ab = 'ab';

-- 清理环境
drop table t1;
drop table t2;