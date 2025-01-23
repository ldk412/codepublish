-- @owner: linruichao
-- @testpoint:  create index:table_name：列存分区表的index：合理报错

--删表
drop table if exists test_index_table_019 cascade;
create table test_index_table_019(id int) PARTITION BY RANGE(id);
CREATE TABLE test_index_table_019_P1 PARTITION OF test_index_table_019 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_019_P2 PARTITION OF test_index_table_019 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_019_P3 PARTITION OF test_index_table_019 FOR VALUES FROM (1000) TO (MAXVALUE);

--插入数据
DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 1..2000 LOOP
            INSERT INTO test_index_table_019 VALUES (i);
        END LOOP;
    END;
$$;
/

explain select * from test_index_table_019 where id = 1985;

--创建索引
drop index if exists partition_index_019;
create index partition_index_019 on test_index_table_019(id);
select relname from pg_class where relname='partition_index_019';

--清理数据
drop index if exists partition_index_019;
drop table if exists test_index_table_019 cascade;
