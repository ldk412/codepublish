
--  @testpoint: 删除 NOT NULL约束，区别大小写
-- @owner: yuchen

drop table if exists FALSE_2;
create table FALSE_2(A INT,b int);
alter table false_2 add constraint cc check(a is not null);
alter table false_2 add constraint DD check(B is not null);

--expect:成功
alter table false_2 drop constraint cc;
--expect:失败
alter table false_2 drop constraint CC;
--expect:成功
alter table false_2 drop constraint dd;
--expect:失败
alter table false_2 drop constraint DD;

drop table if exists FALSE_2;
