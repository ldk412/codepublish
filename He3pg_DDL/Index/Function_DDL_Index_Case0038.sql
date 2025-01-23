-- @owner: linruichao
-- @testpoint: USING method：行存分区表btree组合索引：success

--删表
drop table if exists test_index_table_038 cascade;
create table test_index_table_038(id int,name varchar) PARTITION BY RANGE(id);
CREATE TABLE test_index_table_038_p1 PARTITION OF test_index_table_038 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_038_p2 PARTITION OF test_index_table_038 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_038_p3 PARTITION OF test_index_table_038 FOR VALUES FROM (1000) TO (MAXVALUE);

--插入数据
DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 1..2000 LOOP
            insert into test_index_table_038 values(i);
        END LOOP;
    END;
$$;
/
explain select * from test_index_table_038 where id = 1985;

--创建索引
drop index if exists partition_index_038;
create index partition_index_038 on test_index_table_038 using btree(id, name);
explain select * from test_index_table_038 where id = 1985;
select relname from pg_class where relname='partition_index_038';

--清理数据
drop index if exists partition_index_038;
drop table if exists test_index_table_038 cascade;