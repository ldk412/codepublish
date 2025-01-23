-- @owner: linruichao
-- @testpoint:  create index:table_name：列存分区表的index：success

--删表
drop table if exists test_index_table_018 cascade;
create table test_index_table_018(id int) PARTITION BY RANGE(id);
CREATE TABLE test_index_table_018_P1 PARTITION OF test_index_table_018 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_018_P2 PARTITION OF test_index_table_018 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_018_P3 PARTITION OF test_index_table_018 FOR VALUES FROM (1000) TO (MAXVALUE);

--插入数据
DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 1..2000 LOOP
            INSERT INTO test_index_table_018 VALUES (i);
        END LOOP;
    END;
$$;
/
explain select * from test_index_table_018 where id = 1985;

--创建索引
drop index if exists partition_index_018;
create index partition_index_018 on test_index_table_018(id);
explain select * from test_index_table_018 where id = 1985;
select relname from pg_class where relname='partition_index_018';

--清理数据
drop index if exists partition_index_018;
drop table if exists test_index_table_018 cascade;