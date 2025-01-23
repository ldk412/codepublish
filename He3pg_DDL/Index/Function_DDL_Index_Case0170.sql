-- @owner: linruichao
-- @testpoint:  reindex：schema

--建普通表
drop schema if exists index170 cascade;
create schema index170;

DROP TABLE if EXISTS index170.test_index_table_170 CASCADE;
create table index170.test_index_table_170(c_int int) partition by range(c_int);
CREATE TABLE index170.p1 PARTITION OF index170.test_index_table_170 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE index170.p2 PARTITION OF index170.test_index_table_170 FOR VALUES FROM (100) TO (1000);
CREATE TABLE index170.p3 PARTITION OF index170.test_index_table_170 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE index170.p4 PARTITION OF index170.test_index_table_170 FOR VALUES FROM (5000) TO (10001);

DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 0..10000 LOOP
            INSERT INTO index170.test_index_table_170 VALUES (i);
        END LOOP;
    END;
$$;
/


--建分区索引
drop index if exists index_170_01_p1;
drop index if exists index_170_01_p2;
drop index if exists index_170_01_p3;
drop index if exists index_170_01_p4;
CREATE INDEX index_170_01_p1 ON index170.p1 (c_int);
CREATE INDEX index_170_01_p2 ON index170.p2 (c_int);
CREATE INDEX index_170_01_p3 ON index170.p3 (c_int);
CREATE INDEX index_170_01_p4 ON index170.p4 (c_int);

select relname from pg_class where relname like 'index_170_%' order by relname;
explain select * from index170.test_index_table_170 where c_int > 5000 group by c_int;

--清理环境
DROP TABLE if EXISTS index170.test_index_table_170 CASCADE;
drop schema if exists index170 cascade;