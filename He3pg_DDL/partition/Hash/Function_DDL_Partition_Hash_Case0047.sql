-- @testpoint: Hash分区表结合列约束（PRIMARY KEY） 重复插入相同的值，第二次合理报错
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
create table if not exists partition_hash_tab
(
    id           INTEGER primary key,
    use_filename VARCHAR(20),
    filename     VARCHAR(255),
    text         VARCHAR(2000)
) partition by hash (id);
-- 使用 id 字段进行 hash 分区

-- 创建第一个分区 p1
create table partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0);

-- 创建第二个分区 p2
create table partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功
insert into partition_hash_tab
values (1, '李', '李四', '数学老师');

--step3：插入数据 expect：primary key约束导致合理报错
insert into partition_hash_tab
values (1, '王', '王五', '化学老师');

--step4：查询数据 expect：只包含step1插入的数值
select *
from partition_hash_tab;

--step5：清理环境 expect：成功
drop table if exists partition_hash_tab;
