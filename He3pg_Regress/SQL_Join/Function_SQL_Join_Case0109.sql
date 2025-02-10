-- @testpoint: Regress, Function, SQL_Join, 验证Hash Join的批处理和多批处理
-- @owner: sunhuiying

--step1: 创建表
CREATE TABLE join_foo (id INT);
CREATE TABLE join_bar (id INT);

--step2: 插入数据
INSERT INTO join_foo SELECT generate_series(1, 3);
INSERT INTO join_bar SELECT generate_series(1, 10000);

--step3: 查询数据（修正列引用）
BEGIN; -- 开启事务块
SAVEPOINT settings;
SET LOCAL max_parallel_workers_per_gather = 2;
SET LOCAL work_mem = '4MB';
SET LOCAL enable_parallel_hash = OFF;

EXPLAIN (COSTS OFF)
SELECT COUNT(*)
FROM join_foo
         LEFT JOIN (
    SELECT b1.id FROM join_bar b1 JOIN join_bar b2 USING (id)
) ss ON join_foo.id < ss.id + 1 AND join_foo.id > ss.id - 1;

SELECT COUNT(*)
FROM join_foo
         LEFT JOIN (
    SELECT b1.id FROM join_bar b1 JOIN join_bar b2 USING (id)
) ss ON join_foo.id < ss.id + 1 AND join_foo.id > ss.id - 1;

SELECT * FROM hash_join_batches(
        $$
  SELECT COUNT(*) FROM join_foo
    LEFT JOIN (SELECT b1.id FROM join_bar b1 JOIN join_bar b2 USING (id)) ss
    ON join_foo.id < ss.id + 1 AND join_foo.id > ss.id - 1;
$$);

ROLLBACK TO SAVEPOINT settings; -- 回滚到保存点
COMMIT; -- 提交事务

--step4: 清理表
DROP TABLE join_foo;
DROP TABLE join_bar;