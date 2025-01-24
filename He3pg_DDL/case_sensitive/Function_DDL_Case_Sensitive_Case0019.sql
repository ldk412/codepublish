
--  @testpoint:alter验证表名大小写敏感
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
ALTER TABLE false_1 drop a cascade;
alter table FALSE_1 ADD a INT;

drop table if EXISTS false_1 CASCADE;
