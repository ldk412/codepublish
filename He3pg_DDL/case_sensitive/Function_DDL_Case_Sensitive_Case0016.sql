
--  @testpoint: --函数验证字段名大小写
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
insert into false_1 values(2,5);
insert into false_1 values(2,657);
select length(B) from false_1 where a=2;
select length(b) from false_1 where a=2;

drop table if EXISTS false_1 CASCADE;
