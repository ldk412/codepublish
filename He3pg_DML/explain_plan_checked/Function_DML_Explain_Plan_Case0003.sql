-- @testpoint: explain plan语句结合exist子查询使用
-- @owner: fanfada
--建表
drop table if exists explain_t1;
drop table if exists explain_t2;
create table explain_t1(a int, b int);
create table explain_t2(f1 int,f2 int);
--使用explain plan语句，返回EXPLAIN SUCCESS
explain select a from explain_t1 where exists (select f1 from explain_t2);

--删表
drop table explain_t1;
drop table explain_t2;
