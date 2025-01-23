-- @owner: zhangshuai3
-- @testpoint: 修改表数据，同一个命令执行多次

--建表
drop table if exists temp_table_alter_019;
create global temporary table temp_table_alter_019
(
    c_id   int,
    c_real real,
    c_char char(50) default null,
    c_clob text,
    c_raw  text,
    c_blob bytea,
    c_date date
) on commit preserve rows;
--修改数据类型执行多次
alter table temp_table_alter_019
alter
COLUMN c_raw type varchar(200);
alter table temp_table_alter_019
alter
COLUMN c_raw type text;
alter table temp_table_alter_019
alter
COLUMN c_raw type varchar(200);
alter table temp_table_alter_019
alter
COLUMN c_raw type text;
--插入数据
insert into temp_table_alter_019
values (1, 1.0002, 'dghg', 'jjjsdfghjhjui', '010111100', '010101101',
        date_trunc('hour', timestamp '2001-02-16 20:38:40'));
insert into temp_table_alter_019
values (2, 1.0002, 'dghg', 'jjjsdfghjhjui', '010111100', '010101101',
        date_trunc('hour', timestamp '2001-02-16 20:38:40'));
insert into temp_table_alter_019
select *
from temp_table_alter_019;
insert into temp_table_alter_019
select *
from temp_table_alter_019;
insert into temp_table_alter_019
select *
from temp_table_alter_019;
insert into temp_table_alter_019
select *
from temp_table_alter_019;
insert into temp_table_alter_019
select *
from temp_table_alter_019;
insert into temp_table_alter_019
select *
from temp_table_alter_019;
--查询
select count(*)
from temp_table_alter_019;
--rename
alter table temp_table_alter_019 rename column c_real to c_2;
--real改为varchar
alter table temp_table_alter_019 alter COLUMN c_2 type varchar(20);
--修改数据类型执行多次
alter table temp_table_alter_019 alter COLUMN c_raw type varchar(200);
alter table temp_table_alter_019 alter COLUMN c_raw type text;
alter table temp_table_alter_019 alter COLUMN c_raw type varchar(200);
alter table temp_table_alter_019 alter COLUMN c_raw type text;
--删表
drop table temp_table_alter_019 cascade;

