-- @owner chenyingrui
-- @testpoint: 插入负浮点数，四舍五入

drop table if exists bigint04;
create table bigint04 (name bigint);
insert into bigint04 values (-2.03);
insert into bigint04 values (-122.3340);
select * from bigint04;
drop table bigint04;
