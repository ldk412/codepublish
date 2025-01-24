-- @testpoint: 创建普通hash分区表，验证不支持的数据类型（位串类型） 合理报错
-- @owner: fanfada

--step1：不支持的数据类型，位串类型的bit(n)类型 expect：合理报错
drop table if exists partition_hash_tab_t1;
create table partition_hash_tab_t1
(
    p_id  int,
    p_bit bit(3)
) partition by hash(p_bit);

create table p11 partition of partition_hash_tab_t1 for values WITH (MODULUS 2, REMAINDER 0);
create table p12 partition of partition_hash_tab_t1 for values WITH (MODULUS 2, REMAINDER 1);


--step1：不支持的数据类型，位串类型的bit varying(n)类型 expect：合理报错
drop table if exists partition_hash_tab_t2;
create table partition_hash_tab_t2
(
    p_id  int,
    p_bit bit varying(5)
) partition by hash(p_bit);
create table p21 partition of partition_hash_tab_t2 for values WITH (MODULUS 2, REMAINDER 0);
create table p22 partition of partition_hash_tab_t2 for values WITH (MODULUS 2, REMAINDER 1);


--step2：清理环境 expect：成功
drop table if exists partition_hash_tab_t1;
drop table if exists partition_hash_tab_t2;
