
--  @testpoint:where条件验证大小写不敏感
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
select * from false_1 where b='xx';
select * from false_1 where B='xx';

drop table if EXISTS false_1 CASCADE;
