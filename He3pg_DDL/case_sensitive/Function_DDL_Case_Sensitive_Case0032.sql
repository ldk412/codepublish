
--  @testpoint: --WITH语句验证视图以及视图字段大小写
-- @owner: yuchen

DROP VIEW if exists VIEW_3;
drop table if exists false_3;
create table false_3(A INT,b int);
create or replace view VIEW_3 as select * from FALSE_3;

--expect:成功
with
VIEW_3 AS (SELECT A FROM view_3)
select * from VIEW_3;
with
ad as (select * from VIEW_3)
select * from ad;
with
AD as (select * from view_3)
select * from ad;
with
SYS_VIEWS AS (SELECT B FROM view_3)
SELECT * FROM SYS_VIEWS;

DROP VIEW if exists VIEW_3;
drop table if exists false_3;
