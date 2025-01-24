-- @testpoint: Hash分区表结合（foreign key）on update cascade on delete cascade
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab1;
create table if not exists partition_hash_tab1
(
    id   INTEGER primary key,
    name VARCHAR(20)
) partition by hash (id);
-- 按 id 字段进行哈希分区

-- 创建 partition_hash_tab1 的第一个分区 p1
create table partition_hash_tab1_p1 partition of partition_hash_tab1 for values with (modulus 2, remainder 0);

-- 创建 partition_hash_tab1 的第二个分区 p2
create table partition_hash_tab1_p2 partition of partition_hash_tab1 for values with (modulus 2, remainder 1);

drop table if exists partition_hash_tab2;
create table if not exists partition_hash_tab2
(
    id   INTEGER primary key,
    name VARCHAR(20)
) partition by hash (id);
-- 按 id 字段进行哈希分区

-- 创建 partition_hash_tab2 的第一个分区 p1
create table partition_hash_tab2_p1 partition of partition_hash_tab2 for values with (modulus 2, remainder 0);

-- 创建 partition_hash_tab2 的第二个分区 p2
create table partition_hash_tab2_p2 partition of partition_hash_tab2 for values with (modulus 2, remainder 1);

--step2：使用alter table建立外键 expect：成功
alter table partition_hash_tab2
    add constraint fk_partition_hash_tab2_id foreign key (id) references partition_hash_tab1 (id) on update cascade on delete cascade;

--step3：插入数据 expect：成功
insert into partition_hash_tab1
values (1, '张三');
insert into partition_hash_tab1
values (2, '李四');
insert into partition_hash_tab2
values (1, '张三');
insert into partition_hash_tab2
values (2, '李四');

--step4：查询数据 expect：成功
select *
from partition_hash_tab1;
select *
from partition_hash_tab2;

--step5：清理环境 expect：成功
drop table if exists partition_hash_tab2;
drop table if exists partition_hash_tab1;
