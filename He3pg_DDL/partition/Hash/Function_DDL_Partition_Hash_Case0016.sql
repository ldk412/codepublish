-- @testpoint: 创建普通hash分区表，验证不支持的数据类型（money货币类型） 合理报错
-- @owner: fanfada

--step1：不支持的数据类型，money货币类型 expect：合理报错
drop table if exists partition_hash_tab_t1;
create table partition_hash_tab_t1
(
    p_id    int,
    p_money money
) partition by hash (p_money);

create table p1 partition of partition_hash_tab_t1 for values WITH (MODULUS 2, REMAINDER 0);
create table p2 partition of partition_hash_tab_t1 for values WITH (MODULUS 2, REMAINDER 1);

--step2：清理环境 expect：成功
drop table if exists partition_hash_tab_t1;
