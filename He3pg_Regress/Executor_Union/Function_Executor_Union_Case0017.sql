-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 检查 UNION ALL 的 ORDER BY 是否可以下推到继承的子表，预期成功
drop table if exists t1;
CREATE TEMP TABLE t1 (a text, b text);
CREATE INDEX t1_ab_idx ON t1 ((a || b));
drop table if exists t2;
CREATE TEMP TABLE t2 (ab text PRIMARY KEY);
INSERT INTO t1 VALUES ('a', 'b'), ('x', 'y');
INSERT INTO t2 VALUES ('ab'), ('xy');

drop table if exists t1c;
CREATE TEMP TABLE t1c (b text, a text);
ALTER TABLE t1c INHERIT t1;
drop table if exists t2c;
CREATE TEMP TABLE t2c (primary key (ab)) INHERITS (t2);
INSERT INTO t1c VALUES ('v', 'w'), ('c', 'd'), ('m', 'n'), ('e', 'f');
INSERT INTO t2c VALUES ('vw'), ('cd'), ('mn'), ('ef');
CREATE INDEX t1c_ab_idx on t1c ((a || b));

SET enable_seqscan = ON;
SET enable_indexonlyscan = OFF;

EXPLAIN (COSTS OFF)
SELECT * FROM
(SELECT a || b AS ab FROM t1
UNION ALL
SELECT ab FROM t2) t
ORDER BY 1 LIMIT 8;

SELECT * FROM
(SELECT a || b AS ab FROM t1
UNION ALL
SELECT ab FROM t2) t
ORDER BY 1 LIMIT 8;

reset enable_seqscan;
reset enable_indexscan;
reset enable_bitmapscan;

-- 清理环境
drop table t1c;
drop table t2c;
drop table t1;
drop table t2;