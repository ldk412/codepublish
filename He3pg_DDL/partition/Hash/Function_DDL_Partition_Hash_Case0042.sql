-- @testpoint: Hash分区表结合列约束（default）默认值和数据类型不匹配 合理报错
-- @owner: fanfada

--step1：创建hash分区表 expect：合理报错
drop table if exists partition_hash_tab;
create table partition_hash_tab
(
    id           INTEGER default 'a',
    use_filename VARCHAR(20),
    filename     VARCHAR(255),
    text         VARCHAR(2000)
) partition by hash (id);
-- 按 id 字段进行 hash 分区

-- 创建分区 p1
create table partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0);

-- 创建分区 p2
create table partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);
