-- @testpoint: explain plan语句结合select子查询使用
-- @owner: fanfada

--建表
drop table if exists explain_t009;
drop table if exists explain_t009_bak;
create table explain_t009(a int, b int);
create table explain_t009_bak(f1 int,f2 int);
--使用explain plan语句，返回EXPLAIN SUCCESS
explain select t.a, (select f1 from explain_t009_bak) from explain_t009 t;
--删表
drop table explain_t009;
drop table explain_t009_bak;
