-- @testpoint: explain plan语句结合exists子查询嵌套case when的使用
-- @owner: fanfada

--建表
drop table if exists explain_t010;
drop table if exists explain_t010_bak;
create table explain_t010(a int, b int);
create table explain_t010_bak(f1 int,f2 int);
--使用explain plan语句，返回EXPLAIN SUCCESS
explain select t.a, (case when exists(select f1 from explain_t010_bak where f1 = 1) then 1 end) from explain_t010 t;
--删表
drop table explain_t010;
drop table explain_t010_bak;
