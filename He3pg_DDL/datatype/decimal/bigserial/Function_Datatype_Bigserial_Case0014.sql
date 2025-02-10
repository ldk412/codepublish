-- @owner chenyingrui
-- @testpoint: 插入空值,合理报错ERROR: null value in column "name" of relation "bigserial_14" violates not-null constraint

drop table if exists bigserial_14;
create table bigserial_14 (id int,name bigserial);
insert into bigserial_14 values (1,null);
drop table bigserial_14;