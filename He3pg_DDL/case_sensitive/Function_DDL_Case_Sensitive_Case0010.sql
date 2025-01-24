
--  @testpoint: order by 条件，验证字段大小写
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
select * from false_1 order by B;
select * from false_1 order by b;
select * from false_1 order by a;
select * from false_1 order by A;

drop table if EXISTS false_1 CASCADE;
