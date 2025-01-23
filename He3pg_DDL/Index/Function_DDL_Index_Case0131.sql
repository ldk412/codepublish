-- @owner: linruichao
-- @testpoint: UNUSABLE：分区表普通表设置索引不可用

--建普通表
DROP TABLE if EXISTS test_index_table_131 CASCADE;
create table test_index_table_131(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_131_p1 PARTITION OF test_index_table_131 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_131_p2 PARTITION OF test_index_table_131 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_131_p3 PARTITION OF test_index_table_131 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_131_p4 PARTITION OF test_index_table_131 FOR VALUES FROM (5000) TO (10001);
DO $$
    BEGIN
        FOR i IN 1..10000 LOOP
            INSERT INTO test_index_table_131 VALUES(i);
        END LOOP;
    END;
$$;
/

--建索引
drop index if exists index_131_01;
create index index_131_01 on test_index_table_131(c_int) ;
select relname from pg_class where relname like 'index_131_%' order by relname;
explain select * from test_index_table_131 where c_int >50 group by c_int ;


--清理环境
DROP TABLE if EXISTS test_index_table_131 CASCADE;