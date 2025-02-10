-- @owner: fanfada
-- @testpoint: 创建列存分区表，字段类型为“char”


drop table if exists special_char_12;
create table special_char_12
(
    "char" CHAR(1),
    c2     INT
) partition by range ("char");

-- 创建分区
create table special_char_12_p1 partition of special_char_12 for values from (minvalue) to ('g');

create table special_char_12_p2 partition of special_char_12 for values from ('g') to ('n');

create table special_char_12_p3 partition of special_char_12 for values from ('n') to ('t');

create table special_char_12_p4 partition of special_char_12 for values from ('t') to ('z');

insert into special_char_12
values ('1', 1);
select *
from special_char_12;
drop table if exists special_char_12;