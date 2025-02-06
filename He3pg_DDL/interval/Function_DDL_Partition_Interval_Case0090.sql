--@owner:huangwei
-- @testpoint: 分区,ALTER TABLE MOVE PARTITION 分区表不存在、分区不存在、表空间不存在时合理报错


drop table if exists mytb9;
drop tablespace if exists tsp9;

create table mytb9(col_4 date not null)
partition by range (col_4);
CREATE TABLE mytb9_p1 PARTITION OF mytb9
    FOR VALUES FROM (MINVALUE) TO ('2020-03-01');

--ERROR: he3pg is not support user define tablespace yet
create tablespace tsp9  location 'partition_table_space/tsp1';

-- 分区表不存在
--ERROR: syntax error at or near "move"
alter table partiton_table_00v move partition sys_p1 tablespace a_tablepace_not_exist;
alter table partiton_table_00v move partition sys_p1 tablespace tsp9;
-- 表分区不存在
alter table mytb9 move partition yoyoyo tablespace tsp9;
alter table mytb9 move partition sys_p1 tablespace tsp9;
-- 表空间不存在
alter table mytb9 move partition sys_p1 tablespace a_tablepace_not_exist;
alter table mytb9 move partition mytb9_p1 tablespace a_tablepace_not_exist;

drop table if exists mytb9;
drop tablespace if exists tsp9;