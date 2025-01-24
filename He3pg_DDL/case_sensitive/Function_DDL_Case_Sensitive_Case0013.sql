
--  @testpoint: --WITH语句验证表名大小写
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
with
t1 as (select * from false_1)
select * from t1;
with
t1 as (select * from FALSE_1)
SELECT * FROM t1;

drop table if EXISTS false_1 CASCADE;
