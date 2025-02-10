-- @owner: fanfada
-- @testpoint: 创建行存分区表，分区字段设为name
drop table if exists name_12;
create table name_12
(
    c1 name,
    c2 int
) partition by range (c1);

-- 创建分区
create table name_12_p1 partition of name_12 for values from ('') to ('g');

create table name_12_p2 partition of name_12 for values from ('g') to ('n');

create table name_12_p3 partition of name_12 for values from ('n') to ('q');

create table name_12_p4 partition of name_12 for values from ('q') to ('t');

create table name_12_p5 partition of name_12 for values from ('t') to ('z');

insert into name_12
values ('i', 1);
select *
from name_12;
drop table name_12;