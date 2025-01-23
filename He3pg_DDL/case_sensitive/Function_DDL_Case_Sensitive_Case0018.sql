
--  @testpoint: --delete验证字段名大小写
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
delete from false_1 where B='xx';
delete from false_1 where B is null;
delete from false_1 where b is null;

drop table if EXISTS false_1 CASCADE;
