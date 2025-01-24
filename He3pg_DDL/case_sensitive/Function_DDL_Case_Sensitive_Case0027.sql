
-- @testpoint: --创建视图对象为同名的大写视图
-- @owner: yuchen

drop table if exists false_2 cascade;
drop table if exists false_3 cascade;
create table false_2 (A int,b int);
create table false_3(A INT,b int);
create or replace view view_2 as select * from FALSE_2;
CREATE OR REPLACE VIEW view_2 as select * from false_2;
create or replace view VIEW_3 as select * from FALSE_3;
create or replace view VIEW_2 as select * from false_3;
create view tabl_1 as select a,B from false_2;
create view tabl_2 as select B from false_3;

select * from view_2;
select * from VIEW_2;
create or replace view view_2 as select * from VIEW_2;
--报错，检测到无限递归
select * from view_2;
drop view if exists view_2 cascade;
--expect:失败
create or replace view FALSE_3 AS SELECT * FROM false_3;

--expect:成功
select * from FALSE_3;
select * from false_3;
select * from FALSE_3;
drop view if exists view_1;
DROP VIEW if exists VIEW_2;
drop table if exists false_2 cascade;
drop table if exists false_3 cascade;
