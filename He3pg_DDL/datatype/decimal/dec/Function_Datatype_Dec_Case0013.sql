-- @owner chenyingrui
-- @testpoint: dec数据类型转换至smallint

drop table if exists dec_14;
create table dec_14 (id dec(4,2));
insert into dec_14 values (11.11);
select * from dec_14;

--修改dec类型为smallint
alter table dec_14 alter column id type smallint;
--查询字段修改是否成功
SELECT format_type(a.atttypid,a.atttypmod) as type from pg_class as c,pg_attribute as a where c.relname = 'dec_14' and a.attrelid = c.oid and a.attnum>0;
insert into dec_14 values (11.11);
select * from dec_14;

drop table dec_14;