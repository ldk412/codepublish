
--  @testpoint: --WITH语句验证字段名大小写
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
with
t1 as (select b from false_1)
select * from t1;
with
t1 as (select B from false_1)
select * from t1;

drop table if EXISTS false_1 CASCADE;
