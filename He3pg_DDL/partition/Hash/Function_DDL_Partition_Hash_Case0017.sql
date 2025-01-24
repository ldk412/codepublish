-- @testpoint: 创建普通hash分区表，验证数据类型（网络地址类型）
-- @owner: fanfada

--step1：网络地址类型的cidr类型 expect：成功
drop table if exists partition_hash_tab_t1;
create table partition_hash_tab_t1
(
    p_id   int,
    p_cidr cidr
)
partition by hash(p_cidr);
create table p11 partition of partition_hash_tab_t1 for values WITH (MODULUS 2, REMAINDER 0);
create table p12 partition of partition_hash_tab_t1 for values WITH (MODULUS 2, REMAINDER 1);


--step2：网络地址类型的inet类型 expect：成功
drop table if exists partition_hash_tab_t2;
create table partition_hash_tab_t2
(
    p_id   int,
    p_inet inet
)
partition by hash(p_inet);
create table p21 partition of partition_hash_tab_t2 for values WITH (MODULUS 2, REMAINDER 0);
create table p22 partition of partition_hash_tab_t2 for values WITH (MODULUS 2, REMAINDER 1);


--step2：网络地址类型的macaddr类型 expect：成功
drop table if exists partition_hash_tab_t3;
create table partition_hash_tab_t3
(
    p_id      int,
    p_macaddr macaddr
)
partition by hash(p_macaddr);
create table p31 partition of partition_hash_tab_t3 for values WITH (MODULUS 2, REMAINDER 0);
create table p32 partition of partition_hash_tab_t3 for values WITH (MODULUS 2, REMAINDER 1);


--step3：清理环境 expect：成功
drop table if exists partition_hash_tab_t1;
drop table if exists partition_hash_tab_t2;
drop table if exists partition_hash_tab_t3;
