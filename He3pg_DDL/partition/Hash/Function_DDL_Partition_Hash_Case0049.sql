-- @testpoint: Hash分区表结合生成列（generated）生成列作为分区键

--step1：创建hash分区表 expect：合理报错
drop table if exists partition_hash_tab;
create table if not exists partition_hash_tab
(
    id   INT,                                    -- 定义 id 字段
    p_id INT generated always as (id + 1) stored -- 使用生成列 p_id
) partition by hash (id);
-- 按 id 字段进行 hash 分区

-- 创建第一个分区 p1
create table partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0);

-- 创建第二个分区 p2
create table partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);
