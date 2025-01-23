-- @testpoint: explain plan语句结合delete语句使用
-- @owner: fanfada

--建表
drop table if exists explain_t014;
drop table if exists explain_t014_bak;
drop table if exists explain_t014_bak1;
create table explain_t014(a int, b int);
create table explain_t014_bak(f1 int,f2 int);
create table explain_t014_bak1(f3 int,f4 int);
--使用explain plan语句，返回EXPLAIN SUCCESS
explain delete from explain_t014 where a = (select f1 from explain_t014_bak where f1 = (select f3 from explain_t014_bak1));
--删表
drop table explain_t014;
drop table explain_t014_bak;
drop table explain_t014_bak1;
