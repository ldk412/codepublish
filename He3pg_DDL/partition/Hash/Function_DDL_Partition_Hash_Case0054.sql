-- @testpoint: Hash分区表结合LIKE参数
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
-- 创建 partition_hash_tab 表
create table if not exists partition_hash_tab
(
    id           INTEGER not null,
    use_filename VARCHAR(20),
    filename     VARCHAR(255),
    text         VARCHAR(2000),
    constraint partition_hash_tab_id_nn check (id is not null)
) partition by hash (id);
-- 按 id 字段进行哈希分区

-- 创建 partition_hash_tab 的第一个分区 p1
create table partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0);

-- 创建 partition_hash_tab 的第二个分区 p2
create table partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功
insert into partition_hash_tab
values (1, '李', '李四', '数学老师');
insert into partition_hash_tab
values (2, '王', '王五', '化学老师');

--step3：查询数据 expect：成功
select *
from partition_hash_tab;

--step4：结合like参数建表 expect：成功
create table partition_hash_tab1
(
    like partition_hash_tab
);

--step5：查询数据 expect：成功
select *
from partition_hash_tab1;

--step6：清理环境 expect：成功
drop table if exists partition_hash_tab1;
drop table if exists partition_hash_tab;
