-- @testpoint: explain plan语句结合select语句中where条件的子查询嵌套和子查询运算
-- @owner: fanfada

--建表
drop table if exists explain_t013;
drop table if exists explain_t013_bak;
drop table if exists explain_t013_bak1;
create table explain_t013(a int, b int);
create table explain_t013_bak(f1 int,f2 int);
create table explain_t013_bak1(f3 int,f4 int);
--使用explain plan语句，返回EXPLAIN SUCCESS
explain select t.a  from explain_t013 t where t.a = (select f1 from explain_t013_bak where f2 = (select f3 from explain_t013_bak1)) + 1;
--删表
drop table explain_t013;
drop table explain_t013_bak;
drop table explain_t013_bak1;
