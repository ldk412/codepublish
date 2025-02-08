-- @testpoint: Regress, Function, DDL_Create_view
-- @owner: wuxiaofeng 
create view tt21v as
select * from tt5 natural inner join tt6;
select pg_get_viewdef('tt21v', true);

create view tt22v as
select * from tt5 natural left join tt6;
select pg_get_viewdef('tt22v', true);