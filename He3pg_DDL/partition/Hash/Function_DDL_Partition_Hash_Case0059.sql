-- @testpoint: Hash分区表结合LIKE INCLUDING  INDEXES参数 合理报错
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
drop table if exists partition_hash_tab_like;
-- 创建 partition_hash_tab 表
create table partition_hash_tab
(
    id           INTEGER
        constraint pk_tab primary key,
    use_filename VARCHAR(20),
    filename     VARCHAR(255),
    text         VARCHAR(2000)
) partition by hash (id);

-- 创建第一个分区 p1
create table partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0);

-- 创建第二个分区 p2
create table partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);

-- 如果需要自定义索引，可以手动创建索引
create unique index pk_tab_idx on partition_hash_tab (id);


--step2：插入数据 expect：成功
insert into partition_hash_tab
values (1, '李', '李四', '数学老师');

--step3：结合like参数建表 expect：合理报错
create table partition_hash_tab_like
(
    like partition_hash_tab including indexes
);

--step4：清理环境 expect：成功
drop table if exists partition_hash_tab;
drop table if exists partition_hash_tab_like;
