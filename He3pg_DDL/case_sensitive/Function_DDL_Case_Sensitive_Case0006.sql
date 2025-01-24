
--  @testpoint: --select 验证表名大小写不敏感
-- @owner: yuchen

--expect:成功

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

select * from false_1;
select * from FALSE_1;
select * from falsE_1;

drop table if EXISTS false_1 CASCADE;
