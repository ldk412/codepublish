-- @owner: linruichao
-- @testpoint:  create index:table_name：行存分区表的local index：success

--删表
drop table if exists test_index_table_01 cascade;
create table test_index_table_01(id int) PARTITION BY RANGE(id);
CREATE TABLE test_index_table_01_P1 PARTITION OF test_index_table_01 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_01_P2 PARTITION OF test_index_table_01 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_01_P3 PARTITION OF test_index_table_01 FOR VALUES FROM (1000) TO (MAXVALUE);

--插入数据
DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 1..2000 LOOP
                INSERT INTO test_index_table_01 VALUES (i);
            END LOOP;
    END;
$$;
/

explain select * from test_index_table_01 where id = 1985;

--创建索引
drop index if exists partition_index_01;
create index partition_index_01 on test_index_table_01(id);
explain select * from test_index_table_01 where id = 1985;

--清理数据
drop index if exists partition_index_01;
drop table if exists test_index_table_01 cascade;