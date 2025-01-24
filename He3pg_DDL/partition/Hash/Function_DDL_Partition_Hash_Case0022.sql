-- @testpoint: 创建普通hash分区表，结合函数
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists partition_hash_tab;
create table partition_hash_tab
(
    p_id   int,
    p_name varchar,
    p_age  int
) partition by hash (p_id);
create table p1 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 0);
create table p2 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 1);
create table p3 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 2);
create table p4 partition of partition_hash_tab for values WITH (MODULUS 4, REMAINDER 3);


--step2：创建函数 expect：成功
CREATE OR REPLACE FUNCTION insert_partition_hash()
    RETURNS void
    LANGUAGE plpgsql
AS $$
DECLARE
    insert_str text;
    i integer;
BEGIN
    FOR i IN 0..5 LOOP
            insert_str := 'INSERT INTO partition_hash_tab VALUES (10), (20), (30);';
            EXECUTE insert_str;
        END LOOP;
END;
$$;
/

--step3：调用函数，向分区表中插入数据 expect：成功
select insert_partition_hash();

--step3：查看表中的数据 expect：成功
select * from partition_hash_tab;

--step4：清理环境 expect：成功
drop table partition_hash_tab;
drop function insert_partition_hash();
