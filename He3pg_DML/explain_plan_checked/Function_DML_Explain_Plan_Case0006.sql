-- @testpoint: explain plan语句结合where条件子查询使用
-- @owner: fanfada

--建表
drop table if exists explain_t006;
drop table if exists explain_t006_bak;
create table explain_t006(a int, b int);
create table explain_t006_bak(f1 int,f2 int);
--使用explain plan语句，返回EXPLAIN SUCCESS
explain select * from (select a from explain_t006 where b=(select f1 from explain_t006_bak)) AS subquery;
explain select a from explain_t006 where b=(select f1 from explain_t006_bak);
--删表
drop table explain_t006;
drop table explain_t006_bak;
