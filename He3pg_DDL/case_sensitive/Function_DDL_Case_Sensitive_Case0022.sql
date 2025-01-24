
--  @testpoint: --update验证表名大小写敏感
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
insert into false_1(a) values(6);
insert into false_1(A) values(90);
update FALSE_1 SET a=9 where A is null;
update false_1 set a=9 where a=6;

drop table if EXISTS false_1 CASCADE;
