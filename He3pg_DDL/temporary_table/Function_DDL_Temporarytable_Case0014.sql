-- @owner: zhangshuai3
-- @testpoint: 给表中插入数据，后修改字段的约束，插入数据，违反约束条件，合理报错

--建表
drop table if exists temp_table_alter_014;
create global temporary table temp_table_alter_014
(
    c1  int,
    ad  varchar(4000) null,
    ad1 varchar(4000) null
) on commit preserve rows;
--插入数据
insert into temp_table_alter_014(ad)
values ('unconfirmed');
--创建约束成功
alter table temp_table_alter_014
    add constraint temp_table_alter_015_check check (ad in ('confirmed', 'unconfirmed'));
alter table temp_table_alter_014
    alter column ad set not null;
--插入数据，报错
insert into temp_table_alter_014(ad)
values (3);
--删除约束
alter table temp_table_alter_014 drop constraint temp_table_alter_015_check;
--插入数据，成功
insert into temp_table_alter_014(ad)
values (1);
--查询表
select *
from temp_table_alter_014;
--删表
drop table temp_table_alter_014;
