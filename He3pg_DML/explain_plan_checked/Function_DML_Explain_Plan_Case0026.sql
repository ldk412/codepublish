-- @testpoint: 清理PLAN_TABLE表中的数据
-- @owner: fanfada
--建表
drop table if exists explain_t26;
-- 创建表 explain_t26
CREATE TABLE explain_t26(a INT, b INT);

-- 插入数据
-- 使用 generate_series 函数生成两列数据
INSERT INTO explain_t26(a, b)
SELECT * FROM generate_series(1, 500) AS a, generate_series(500, 1000) AS b;

-- 使用 EXPLAIN 语句查看查询计划
-- PostgreSQL 使用 EXPLAIN 而非 EXPLAIN PLAN，这里直接运行 EXPLAIN 来返回查询计划
EXPLAIN SELECT count(*) FROM explain_t26;

--删表
drop table explain_t26;
