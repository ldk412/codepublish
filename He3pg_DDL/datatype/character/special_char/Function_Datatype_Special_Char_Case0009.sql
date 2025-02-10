-- @owner: fanfada
-- @testpoint: 创建行存分区表，设定分区字段为“char”
-- @modifier: opentestcase001
-- @modified at: 2020-11-16

drop table if exists special_char_09;
create table special_char_09
(
    "char" CHAR(1),
    c2     INT
) partition by range ("char");
-- 需要确保 c1 可以进行比较

-- 创建分区
create table special_char_09_p1 partition of special_char_09 for values from (minvalue) to ('g');

create table special_char_09_p2 partition of special_char_09 for values from ('g') to ('n');

create table special_char_09_p3 partition of special_char_09 for values from ('n') to ('t');

create table special_char_09_p4 partition of special_char_09 for values from ('t') to ('z');


insert into special_char_09
values ('m', 1);
select *
from special_char_09;
drop table special_char_09;