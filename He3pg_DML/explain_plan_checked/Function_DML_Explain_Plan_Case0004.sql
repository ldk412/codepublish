-- @testpoint: explain plan语句结合not exists子查询使用
-- @owner: fanfada
--建表
drop table if exists explain_t004;
drop table if exists explain_t004_bak;
create table explain_t004(a int, b int);
create table explain_t004_bak(f1 int,f2 int);
--使用explain plan语句，返回EXPLAIN SUCCESS
explain select * from explain_t004 where not exists(select f1 from explain_t004_bak);

--删表
drop table explain_t004;
drop table explain_t004_bak;
