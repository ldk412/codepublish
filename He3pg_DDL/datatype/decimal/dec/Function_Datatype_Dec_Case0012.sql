-- @owner chenyingrui
-- @testpoint: dec数据类型转换至float8

drop table if exists dec_13;
create table dec_13 (id dec(4,2));
insert into dec_13 values (11.11);
select * from dec_13;

--修改dec类型为float8
alter table dec_13 alter column id type float8;
--查询字段修改是否成功
SELECT format_type(a.atttypid,a.atttypmod) as type from pg_class as c,pg_attribute as a where c.relname = 'dec_13' and a.attrelid = c.oid and a.attnum>0;
insert into dec_13 values (11.11);
select * from dec_13;

drop table dec_13;