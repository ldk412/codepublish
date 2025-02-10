-- @owner chenyingrui
-- @testpoint: 插入正浮点数，四舍五入

drop table if exists bigserial_03;
create table bigserial_03 (name bigserial);
insert into bigserial_03 values (12122.12);
select * from bigserial_03;
drop table bigserial_03;
