-- @owner: linruichao
-- @testpoint: REBUILD：分区表普通表设置索引不可用后重建

--建普通表
DROP TABLE if EXISTS test_index_table_135 CASCADE;
create table test_index_table_135(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_135_p1 PARTITION OF test_index_table_135 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_135_p2 PARTITION OF test_index_table_135 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_135_p3 PARTITION OF test_index_table_135 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_135_p4 PARTITION OF test_index_table_135 FOR VALUES FROM (5000) TO (10001);
DO $$
    BEGIN
        FOR i IN 1..10000 LOOP
            insert into test_index_table_135 values(i);
        END LOOP;
    END;
$$;
/

select relname from pg_class where relname like 'index_135_%' order by relname;
explain select * from test_index_table_135 where c_int >50 group by c_int ;

--清理环境
DROP TABLE if EXISTS test_index_table_135 CASCADE;