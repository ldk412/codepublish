-- @owner chenyingrui
-- @testpoint: 插入负浮点数，四舍五入

drop table if exists bigserial_16;
create table bigserial_16 (name bigserial);
insert into bigserial_16 values (-12122.23);
insert into bigserial_16 values (-0.0000066);
insert into bigserial_16 values (-9999.99999);
select * from bigserial_16;
drop table bigserial_16;
