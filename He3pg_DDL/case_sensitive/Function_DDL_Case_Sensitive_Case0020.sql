
--  @testpoint: --delete验证表名大小写敏感
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
delete from FALSE_1 where 1=1;
delete from false_1 where 1=1;
SELECT * FROM falsE_1 where 1=1;
select * from false_1 where 1=1;
delete from falsE_1 where 1=1;
SELECT * FROM falsE_1 where 1=1;

drop table if EXISTS false_1 CASCADE;
