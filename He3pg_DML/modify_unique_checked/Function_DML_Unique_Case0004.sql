-- @testpoint: 修改类型为bolb和colb的字段时，指定为其他类型，并添加unique约束，合理报错
-- @owner: yuchen

drop table if exists tab2;
create table tab2
(
    c_id       int,
    c_integer  integer,
    c_real     real,
    c_float    float,
    c_decimal  decimal(38),
    c_decimal1 decimal,
    c_numeric  numeric(38),
    c_char     char(50) default null,
    c_varchar  varchar(20)
);
--expect:报错
alter table tab2 modify c_float int unique;
alter table tab2 modify c_decimal1 int unique;

drop table if exists tab2;
