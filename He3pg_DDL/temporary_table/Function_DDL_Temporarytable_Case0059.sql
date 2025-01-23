-- @owner: zhangshuai3
-- @testpoint: 创建本地临时表分区表，合理报错

--建表
drop table if exists temp_table_059;
create temporary table temp_table_059
(
    cd_demo_sk                integer               not null,
    cd_gender                 char(1)                       ,
    cd_marital_status         char(1)                       ,
    cd_education_status       char(20)                      ,
    cd_purchase_estimate      integer                       ,
    cd_credit_rating          char(10)                      ,
    cd_dep_count              integer                       ,
    cd_dep_employed_count     integer                       ,
    cd_dep_college_count      integer
) partition by range (cd_demo_sk);
create table temp_table_0591 partition of temp_table_059 for values from (minvalue ) to (1000);
create table temp_table_0592 partition of temp_table_059 for values from (1000 ) to (7700);
create table temp_table_0593 partition of temp_table_059 for values from (7700 ) to (33700);
create table temp_table_0594 partition of temp_table_059 for values from (33700 ) to (57300);
create table temp_table_0595 partition of temp_table_059 for values from (57300 ) to (1357300);
create table temp_table_0596 partition of temp_table_059 for values from (135700 ) to (203300);
create table temp_table_0597 partition of temp_table_059 for values from (203300 ) to (208700);
create table temp_table_0598 partition of temp_table_059 for values from (208700 ) to (238700);
create table temp_table_0599 partition of temp_table_059 for values from (238700 ) to (268700);
create table temp_table_05910 partition of temp_table_059 for values from (268700 ) to (298700);
create table temp_table_05911 partition of temp_table_059 for values from (298700 ) to (338700);
create table temp_table_05912 partition of temp_table_059 for values from (338700 ) to (368700);
create table temp_table_05913 partition of temp_table_059 for values from (368700 ) to (398700);
create table temp_table_05914 partition of temp_table_059 for values from (398700 ) to (438700);
create table temp_table_05915 partition of temp_table_059 for values from (438700 ) to (maxvalue);

--清理环境:no need to clean