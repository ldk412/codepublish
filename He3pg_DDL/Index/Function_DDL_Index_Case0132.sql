-- @owner: linruichao
-- @testpoint: UNUSABLE：自动拓展分区表设置索引不可用,合理报错

--建自动拓展分区表
DROP TABLE if EXISTS test_index_table_132 CASCADE;
create table test_index_table_132(
    c_int int,
    c_date date
) partition by range(c_date);
CREATE TABLE test_index_table_132_p1 PARTITION OF test_index_table_132 FOR VALUES FROM ('2020-08-01') TO ('2020-09-01');
CREATE TABLE test_index_table_132_p2 PARTITION OF test_index_table_132 FOR VALUES FROM ('2020-09-01') TO ('2020-10-01');
CREATE TABLE test_index_table_132_p3 PARTITION OF test_index_table_132 FOR VALUES FROM ('2020-10-01') TO ('2020-11-01');

DO $$
    BEGIN
        FOR i IN 1..30 LOOP
                INSERT INTO test_index_table_132 (c_int, c_date) VALUES (i,to_date('2020-08-01', 'yyyy-mm-dd') + INTERVAL '1 day' * i );
            END LOOP;
    END;
$$;
/

--建索引
drop index if exists index_132_01;
create index index_132_01 on test_index_table_132(c_int) ;
select relname from pg_class where relname like 'index_132_%' order by relname;
explain select * from test_index_table_132 where c_int >10 group by c_int,c_date ;

--清理环境
DROP TABLE if EXISTS test_index_table_132 CASCADE;

