
--  @testpoint: --update验证字段名大小写敏感
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
update false_1 set B=0 where 1=1;
update false_1 set b=0 where 1=1;
update false_1 set a=1 where B='n';

drop table if EXISTS false_1 CASCADE;
