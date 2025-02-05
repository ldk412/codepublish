-- @testpoint: 同一字段同时修改为not null和null，合理报错
-- @owner: jikang



drop table if exists test cascade;
create table test(id int);
alter table test alter id set not null,
    alter id set default null;
drop table if exists test cascade;
