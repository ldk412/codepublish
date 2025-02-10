-- @owner chenyingrui
-- @testpoint: dec数据类型转换至date，合理报错ERROR: column "id" cannot be cast automatically to type date


drop table if exists dec_15;
CREATE  TABLE dec_15 (id DEC(4,2));
insert into dec_15 values (11.11);
select * from dec_15;


--修改dec数据类型为date
alter table dec_15 alter column id type date;
drop table dec_15;