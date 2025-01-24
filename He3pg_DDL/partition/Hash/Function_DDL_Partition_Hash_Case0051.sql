-- @testpoint: Hash分区表结合（DEFERRABLE INITIALLY IMMEDIATE）
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
create table if not exists partition_hash_tab
(
    id   INTEGER primary key deferrable initially immediate,
    name VARCHAR(20)
) partition by hash (id);
-- 按 id 字段进行哈希分区

-- 创建第一个分区 p1
create table partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0);

-- 创建第二个分区 p2
create table partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功
insert into partition_hash_tab
values (1, '李四');
insert into partition_hash_tab
values (2, '王五');

--step3：查询数据 expect：成功
select *
from partition_hash_tab;

--step4：清理环境 expect：成功
drop table if exists partition_hash_tab cascade;
