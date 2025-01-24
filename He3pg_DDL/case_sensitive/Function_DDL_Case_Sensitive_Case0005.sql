
--  @testpoint: --insert子查询语句验证表名大小写
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
insert into false_1 select * from False_1;
insert into falsE_1 select * from False_1;
insert into falsE_1 values(8);
insert into false_1 select * from falsE_1;
select * from false_1;
insert into false_1 select * from false_1;

drop table if EXISTS false_1 CASCADE;
