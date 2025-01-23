-- @owner: linruichao
-- @testpoint: USING method：列存local分区表psort组合索引, 合理报错

--删表
drop table if exists test_index_table_042 cascade;
create table test_index_table_042(id int,name varchar) PARTITION BY RANGE(id);
CREATE TABLE test_index_table_042_p1 PARTITION OF test_index_table_042 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_042_p2 PARTITION OF test_index_table_042 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_042_p3 PARTITION OF test_index_table_042 FOR VALUES FROM (1000) TO (MAXVALUE);

--插入数据
DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 1..2000 LOOP
            insert into test_index_table_042 values(i);
        END LOOP;
    END;
$$;
/
explain select * from test_index_table_042 where id = 1985;

--创建索引
drop index if exists index_042;
create index index_042 on test_index_table_042 using psort(id, name);
explain select * from test_index_table_042 where id = 1985;
select relname from pg_class where relname='index_042';

--清理数据
drop index if exists index_042;
drop table if exists test_index_table_042 cascade;