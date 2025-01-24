
--  @testpoint: 删除视图，区分视图的大小写
-- @owner: yuchen

drop view if exists VIEW_3;
drop table if exists FALSE_3;
drop view if exists VIEW_2;
drop table if exists FALSE_2;
create table FALSE_3(A INT,f int);
create or replace view VIEW_3 as select * from FALSE_3;
create table FALSE_2(A INT,f int);
create or replace view VIEW_2 as select * from FALSE_2;

--expect:成功
drop view VIEW_3;
DROP VIEW view_2;

--expect:报错
select * from view_2;
SELECT * FROM VIEW_2 order by 1;
drop view VIEW_2;
DROP VIEW view_3;
SELECT * FROM view_3;
select * from VIEW_2;

drop view if exists VIEW_3;
drop table if exists FALSE_3;
