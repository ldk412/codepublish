-- @testpoint: 同一字段同时修改类型，合理报错
-- @owner: jikang




--修改同一字段为相同类型int两次
drop table if exists test cascade;
create table test(id int);
alter table test alter column id type int,
    alter id type int;
drop table if exists test cascade;


--实际：修改成功





--修改同一字段为不同类型两次
drop table if exists test cascade;
create table test(id int);
alter table test alter id type int, alter id type char;
drop table if exists test cascade;


--实际：修改成功



--修改同一字段相同类型不同长度
drop table if exists test cascade;
create table test(id char);
alter table test alter id type char(20),alter id type char(30);
drop table if exists test cascade;

--实际，合理报错提示
