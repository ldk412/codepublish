-- @testpoint: PLAN_TABLE进行insert操作，合理报错
-- @owner: fanfada
--建表
drop table if exists explain_t23;
drop table if exists explain_plan_output;
-- 创建表 explain_t23
CREATE TABLE explain_t23(a INT, b INT);

-- 插入数据
INSERT INTO explain_t23
SELECT * FROM generate_series(1, 500) AS a, generate_series(500, 1000) AS b;

-- 使用 EXPLAIN 语句来显示查询计划
EXPLAIN (FORMAT TEXT) SELECT count(*) FROM explain_t23;

-- 如果需要存储 EXPLAIN 输出，可以将其插入自定义表中
-- 创建存储 EXPLAIN 结果的表
CREATE TABLE explain_plan_output (
                                     query_plan TEXT
);

-- 将 EXPLAIN 结果插入自定义表
INSERT INTO explain_plan_output(query_plan)

-- 查询自定义表中的 EXPLAIN 输出
SELECT * FROM explain_plan_output;

--删表
drop table explain_t23;
