-- @testpoint: Hash分区表结合生成列（generated）
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
create table if not exists partition_hash_tab
(
    id   INT,
    p_id INT generated always as (id + 1) stored
) partition by hash (id);
-- 按 id 字段进行 hash 分区

-- 创建第一个分区 p1
create table partition_hash_tab_p1 partition of partition_hash_tab for values with (modulus 2, remainder 0);

-- 创建第二个分区 p2
create table partition_hash_tab_p2 partition of partition_hash_tab for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功
do
$$
    begin
        for i in 1..20
            loop
                insert into partition_hash_tab values (i);
            end loop;
    end;
$$;
/

--step3：查询数据 expect：成功
select count(*)
from partition_hash_tab;

--step4：清理环境 expect：成功
drop table if exists partition_hash_tab;
