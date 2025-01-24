-- @testpoint: 创建普通hash分区表，验证分区个数
-- @owner: fanfada

--step1：只定义分区列，不创建分区 expect：成功
drop table if exists partition_hash_tab_num0;
create table partition_hash_tab_num0
(
    p_id   int,
    p_name varchar
) partition by hash(p_id);

--step2：分区个数为1 expect：成功
drop table if exists partition_hash_tab_num1;
create table partition_hash_tab_num1
(
    p_id   int,
    p_name varchar
)
partition by hash(p_id);
create table p1 partition of partition_hash_tab_num1 for values WITH (MODULUS 1, REMAINDER 0);


--step2：分区个数为2 expect：成功
drop table if exists partition_hash_tab_num2;
create table partition_hash_tab_num2
(
    p_id   int,
    p_name varchar
)
partition by hash(p_id);
create table p21 partition of partition_hash_tab_num2 for values WITH (MODULUS 2, REMAINDER 0);
create table p22 partition of partition_hash_tab_num2 for values WITH (MODULUS 2, REMAINDER 1);


--step3：清理环境 expect：成功
drop table if exists partition_hash_tab_num0;
drop table if exists partition_hash_tab_num1;
drop table if exists partition_hash_tab_num2;
