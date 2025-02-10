-- @owner chenyingrui
-- @testpoint: dec数据类型转换至varchar

drop table if exists dec_02;
create table dec_02 (id dec(4,2));
insert into dec_02 values (11.11);
select * from dec_02;
--修改dec类型为varchar
alter table dec_02 alter column id type varchar(200);
--查询字段修改是否成功
SELECT format_type(a.atttypid,a.atttypmod) as type from pg_class as c,pg_attribute as a where c.relname = 'dec_02' and a.attrelid = c.oid and a.attnum>0;
insert into dec_02 values (11.11);
select * from dec_02;

drop table dec_02;