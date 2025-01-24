
--  @testpoint: --alter drop 验证字段名大小写敏感
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
alter table false_1 drop column B;
alter table FALSE_1 ADD b INT;
alter table false_1 drop column b;

drop table if EXISTS false_1 CASCADE;
