-- @owner: linruichao
-- @testpoint: USING method：列存local分区表btree组合索引：success

--删表
drop table if exists test_index_table_041 cascade;
create table test_index_table_041(id int,name varchar) PARTITION BY RANGE(id);
CREATE TABLE test_index_table_041_p1 PARTITION OF test_index_table_041 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_041_p2 PARTITION OF test_index_table_041 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_041_p3 PARTITION OF test_index_table_041 FOR VALUES FROM (1000) TO (MAXVALUE);

--插入数据
DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 1..2000 LOOP
            insert into test_index_table_041 values(i);
        END LOOP;
    END;
$$;
/
explain select * from test_index_table_041 where id = 1985;

--创建索引
drop index if exists index_041;
create index index_041 on test_index_table_041 using btree(id, name);
explain select * from test_index_table_041 where id = 1985;
select relname from pg_class where relname='index_041';

--清理数据
drop index if exists index_041;
drop table if exists test_index_table_041 cascade;