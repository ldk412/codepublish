-- @owner: linruichao
-- @testpoint: 在同一列建索引1000+次

--建普通表
DROP TABLE if EXISTS test_index_table_171 CASCADE;
create table test_index_table_171(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_171_p1 PARTITION OF test_index_table_171 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_171_p2 PARTITION OF test_index_table_171 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_171_p3 PARTITION OF test_index_table_171 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_171_p4 PARTITION OF test_index_table_171 FOR VALUES FROM (5000) TO (10001);

DO $$
    DECLARE
        sqlstat TEXT;
        name TEXT;
        i INT;
    BEGIN
        FOR i IN 0..1000 LOOP
                name := 'index_171_' || i;
                sqlstat := 'DROP INDEX IF EXISTS ' || name || ';';
                EXECUTE sqlstat;

                sqlstat := 'CREATE INDEX ' || name || ' ON test_index_table_171 USING BTREE (c_int);';
                EXECUTE sqlstat;
            END LOOP;
    END;
$$;
/

select count(relname) from pg_class where relname like 'index_171_%';
explain select c_int from test_index_table_171 where c_int > 5000 group by c_int;

--清理环境
DROP TABLE if EXISTS test_index_table_171 CASCADE;
