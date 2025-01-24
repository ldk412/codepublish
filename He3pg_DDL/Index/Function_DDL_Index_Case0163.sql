-- @owner: linruichao
-- @testpoint: truncate之后做reindex

--建普通表
DROP TABLE if EXISTS test_index_table_163 CASCADE;
create table test_index_table_163(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_163_p1 PARTITION OF test_index_table_163 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_163_p2 PARTITION OF test_index_table_163 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_163_p3 PARTITION OF test_index_table_163 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_163_p4 PARTITION OF test_index_table_163 FOR VALUES FROM (5000) TO (10001);
DO $$
    BEGIN
        FOR i IN 1..10000 LOOP
            insert into test_index_table_163 values(i);
        END LOOP;
    END;
$$;
/

--建local索引
drop index if exists index_163_01_p1;
drop index if exists index_163_01_p2;
drop index if exists index_163_01_p3;
drop index if exists index_163_01_p3;
CREATE INDEX index_163_01_p1 ON test_index_table_163_p1 (c_int);
CREATE INDEX index_163_01_p2 ON test_index_table_163_p2 (c_int);
CREATE INDEX index_163_01_p3 ON test_index_table_163_p3 (c_int);
CREATE INDEX index_163_01_p4 ON test_index_table_163_p4 (c_int);
select relname from pg_class where relname like 'index_163_%' order by relname;
explain select * from test_index_table_163 where c_int > 500 group by c_int;

--清理环境
DROP TABLE if EXISTS test_index_table_163 CASCADE;