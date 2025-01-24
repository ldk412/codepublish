
--  @testpoint: --select 验证字段名大小写不敏感
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功

select A from false_1;
select a from false_1;
select b from false_1;
select B from false_1;
select a,A,b from false_1;
select a,B from false_1;

drop table if EXISTS false_1 CASCADE;
