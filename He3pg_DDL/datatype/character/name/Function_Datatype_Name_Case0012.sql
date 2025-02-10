-- @owner: fanfada
-- @testpoint: 创建列存分区表，分区字段设为name,合理报错

drop table if exists name_15;
--name类型不支持列存
create table name_15
(
    c1 name,
    c2 int
) partition by range (c1);

-- 创建分区
create table name_15_p1 partition of name_15 for values from ('') to ('g');

create table name_15_p2 partition of name_15 for values from ('g') to ('n');

create table name_15_p3 partition of name_15 for values from ('n') to ('q');

create table name_15_p4 partition of name_15 for values from ('q') to ('t');

create table name_15_p5 partition of name_15 for values from ('t') to ('z');

insert into name_15
values ('d', 1);
select *
from name_15;
drop table name_15;