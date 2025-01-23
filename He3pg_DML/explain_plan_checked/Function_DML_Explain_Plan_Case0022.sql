-- @testpoint: EXPLAIN PLAN语句中参数STATEMENT_ID测试，STATEMENT_ID超过30字节，合理报错
-- @owner: fanfada
--建表
drop table if exists explain_t22;
create table explain_t22(a int, b int);
--插入数据
insert into explain_t22 values(generate_series(1,500),generate_series(500,10000));
-- 使用 EXPLAIN 查询计划，返回查询计划
EXPLAIN (FORMAT TEXT) SELECT count(*) FROM explain_t22;

-- 查询 EXPLAIN 输出
EXPLAIN (FORMAT TEXT) SELECT max(b) FROM explain_t22;

-- 查询 EXPLAIN 输出，找出操作细节
EXPLAIN (FORMAT TEXT) SELECT min(b) FROM explain_t22;

-- 清理表内容
DELETE FROM explain_t22;
