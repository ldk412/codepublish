-- @owner: linruichao
-- @testpoint: 在同一列重复删除和创建同一索引1000+次

--建普通表
DROP TABLE if EXISTS test_index_table_172 CASCADE;
create table test_index_table_172(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_172_p1 PARTITION OF test_index_table_172 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_172_p2 PARTITION OF test_index_table_172 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_172_p3 PARTITION OF test_index_table_172 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_172_p4 PARTITION OF test_index_table_172 FOR VALUES FROM (5000) TO (10001);

DO $$
DECLARE
    i INT;
BEGIN
    FOR i IN 0..1000 LOOP
            drop index if exists index_172_01;
            create index index_172_01 on test_index_table_172 using btree(c_int);
    END LOOP;
END $$;

select relname from pg_class where relname like 'index_172_%';
explain select c_int from test_index_table_172 where c_int > 5000 group by c_int;

--清理环境
DROP TABLE if EXISTS test_index_table_172 CASCADE;
