-- @testpoint: Hash分区表上以concurrently方式创建索引，合理报错
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
create table partition_hash_tab
(
    p_id int
)
partition by hash(p_id);
create table p1 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 0);
create table p2 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 1);
create table p3 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 2);
create table p4 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 3);


--step2：插入数据 expect：成功
do $$
    BEGIN
      for i in 1..2000 LOOP
        insert into partition_hash_tab values(i);
      end LOOP;
    end;
$$;
/

--step3：创建concurrently索引 expect：合理报错
CREATE INDEX CONCURRENTLY partition_index_1 ON partition_hash_tab (p_id);

--step4：清理环境 expect：成功
drop index if exists partition_index_1;
drop table if exists partition_hash_tab cascade;
