-- @owner: linruichao
-- @testpoint: REBUILD：自动拓展分区表设置索引不可用后重建

--建自动拓展分区表
DROP TABLE if EXISTS test_index_table_136 CASCADE;
create table test_index_table_136(
 c_int int,
 c_date date
) partition by range(c_date);
CREATE TABLE test_index_table_136_p1 PARTITION OF test_index_table_136 FOR VALUES FROM ('2020-08-01') TO ('2020-09-01');
CREATE TABLE test_index_table_136_p2 PARTITION OF test_index_table_136 FOR VALUES FROM ('2020-09-01') TO ('2020-10-01');
CREATE TABLE test_index_table_136_p3 PARTITION OF test_index_table_136 FOR VALUES FROM ('2020-10-01') TO ('2020-11-01');

DO $$
BEGIN
    FOR i IN 1..30 LOOP
        INSERT INTO test_index_table_136 (c_int, c_date) VALUES (i,to_date('2020-08-01', 'yyyy-mm-dd') + INTERVAL '1 day' * i );
    END LOOP;
END;
$$;
/

--建索引
drop index if exists index_136_01_p1;
drop index if exists index_136_01_p2;
CREATE INDEX index_136_01_p1 ON test_index_table_132_p1 (c_int);
CREATE INDEX index_136_01_p2 ON test_index_table_132_p2 (c_int);
select relname from pg_class where relname like 'index_136_%' order by relname;
explain select * from test_index_table_136 where c_int >10 group by c_int,c_date;

--清理环境
DROP TABLE if EXISTS test_index_table_136 CASCADE;