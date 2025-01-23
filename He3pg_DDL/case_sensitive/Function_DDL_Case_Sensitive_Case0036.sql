
--  @testpoint: --创建 NOT NULL约束，区别大小写
-- @owner: yuchen

drop table if exists FALSE_2;
create table FALSE_2(A INT,b int);

delete from false_2 where a is null;
--expect:成功
alter table false_2 add constraint cc check(a is not null);
--expect:失败
alter table false_2 add constraint CC check(A is not null);
--expect:成功
alter table false_2 add constraint DD check(B is not null);
--expect:失败
alter table false_2 add constraint DD check(b is not null);

drop table if exists FALSE_2;
