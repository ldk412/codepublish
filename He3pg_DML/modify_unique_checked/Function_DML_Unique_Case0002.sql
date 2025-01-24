-- @testpoint: 不指定数据类型修改列约束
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
alter table tab2
    add constraint un2 unique (c_real);
drop table if exists tab2;
