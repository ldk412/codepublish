-- @testpoint: hash分区表结合表约束（default）
-- @owner: fanfada

--step1：创建hash分区表 expect：合理报错
drop table if exists partition_hash_tab;
create table partition_hash_tab
(
    id           INTEGER,
    use_filename VARCHAR(20),
    filename     VARCHAR(255) default 'aaa',
    text         VARCHAR(2000)
) partition by hash (id);
-- 使用 hash 分区方式，按 id 字段

-- 创建第一个分区 p1
create table partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0);

-- 创建第二个分区 p2
create table partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);
