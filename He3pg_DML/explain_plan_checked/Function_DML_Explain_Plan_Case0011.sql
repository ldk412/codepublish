-- @testpoint: explain plan语句结合where条件子查询嵌套case when和exists的使用
-- @owner: fanfada

--建表
drop table if exists explain_t011;
drop table if exists explain_t011_bak;
create table explain_t011(a int, b int);
create table explain_t011_bak(f1 int,f2 int);
--使用explain plan语句，返回EXPLAIN SUCCESS
explain select t.a  from explain_t011 t where t.b = (case when exists(select f1 from explain_t011_bak where f1 = 1) then 1 end);
--删表
drop table explain_t011;
drop table explain_t011_bak;
