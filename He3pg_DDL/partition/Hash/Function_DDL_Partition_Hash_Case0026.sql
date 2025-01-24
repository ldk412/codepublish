-- @testpoint: Hash分区表创建部分索引:(psort)：成功
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
create table partition_hash_tab
(
    p_id int
) partition by hash (p_id);
create table p1 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 0);
create table p2 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 1);
create table p3 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 2);
create table p4 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 3);


--step2：插入数据 expect：成功
DO $$
    BEGIN
        FOR i IN 1..2000 LOOP
                INSERT INTO partition_hash_tab (p_id) VALUES (i);
            END LOOP;
    END;
$$;
/

--step3：创建部分索引：psrot索引 expect：合理报错
DROP INDEX IF EXISTS partition_index_1;
DROP TABLE IF EXISTS partition_hash_tab CASCADE;

--step4：清理数据 expect：成功
drop index if exists partition_index_1;
drop table if exists partition_hash_tab cascade;
