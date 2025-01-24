-- @testpoint: 创建普通hash分区表，并更改分区表的所属表空间 合理报错
-- @owner: fanfada

--step1：创建表空间 except：成功
drop tablespace if exists tabspace01;
drop tablespace if exists tabspace02;

-- he3pg is not support user define tablespace yet，合理报错
CREATE TABLESPACE tabspace01 LOCATION 'tablespace/tablespace01';
-- he3pg is not support user define tablespace yet，合理报错
CREATE TABLESPACE tabspace01 LOCATION 'tablespace/tablespace02';

--step2：创建hash分区表，并指定表空间 except：合理报错
drop table if exists partition_hash_tab;
create table partition_hash_tab
(
    p_id  int,
    p_age int
) tablespace tabspace01 partition by hash (p_id);
create table p1 partition of partition_hash_tab for values WITH (MODULUS 2, REMAINDER 0);
create table p2 partition of partition_hash_tab for values WITH (MODULUS 2, REMAINDER 1);

--step4：清理环境 except：成功
drop table if exists partition_hash_tab;
drop tablespace if exists tabspace01;
drop tablespace if exists tabspace02;
