
--  @testpoint: --创建UNIQUE约束区别大小写
-- @owner: yuchen
drop table if exists false_2 cascade;
create table false_2(a int,b int);

insert into false_2 values(1,2),(2,3),(3,4),(4,5);
--expect:成功
alter table false_2 add constraint yy unique(a);
--expect:失败
alter table false_2 add constraint YY unique(A);
--expect:成功
alter table false_2 add constraint zz unique(B);
--expect:失败
alter table false_2 add constraint zz unique(b);
--expect:成功
alter table false_2 drop constraint yy;
--expect:失败
alter table false_2 drop constraint YY;
--expect:成功
alter table false_2 drop constraint ZZ;
--expect:失败
alter table false_2 drop constraint zZ;
--expect:失败
alter table false_2 drop constraint zz;

drop table if exists false_2 cascade;
