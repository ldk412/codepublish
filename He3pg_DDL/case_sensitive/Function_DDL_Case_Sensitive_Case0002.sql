
--  @testpoint: --insert验证表名不区分大小写
-- @owner: yuchen

--expect:成功
drop table if exists falsE_1 cascade;
create table false_1(a int);
insert into false_1 values(4);
insert into FALSE_1 values(4);
drop table if exists falsE_1 cascade;
