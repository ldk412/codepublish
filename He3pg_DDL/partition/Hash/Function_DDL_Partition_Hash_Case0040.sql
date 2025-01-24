-- @testpoint: Hash分区表结合表约束（not null）合理报错
-- @owner: fanfada

--step1：创建Hash分区表 expect：合理报错
drop table if exists partition_hash_tab;
create table partition_hash_tab
(
    id           INTEGER, -- PostgreSQL 中使用 INTEGER 类型来代替 NUMBER 类型
    use_filename VARCHAR(20),
    filename     VARCHAR(255),
    text         VARCHAR(2000)
) partition by hash (id);
-- 使用 HASH 分区

-- 创建具体的分区
create table partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0);

create table partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);

--step2：清理环境 expect：成功
--无需清理环境
