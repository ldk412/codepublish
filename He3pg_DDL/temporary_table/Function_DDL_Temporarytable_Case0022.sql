-- @owner: zhangshuai3
-- @testpoint: 创建临时分区表，合理报错

--建表
drop table if exists temp_table_022;
create temporary table temp_table_022
(
    empno    varchar(20) not null,
    empname  varchar(20),
    job      varchar(20),
    mgr      decimal(38),
    hiredate date,
    salary   decimal(38),
    deptno   decimal(38)
) partition by range (salary);

create  table user_part_tables1_part01 partition of temp_table_022 for values from (minvalue ) to (1000);
create  table user_part_tables1_part02 partition of temp_table_022 for values from (1000 ) to (2000);
create  table user_part_tables1_part03 partition of temp_table_022 for values from (2000 ) to (6000);


--清理环境:no need to clean