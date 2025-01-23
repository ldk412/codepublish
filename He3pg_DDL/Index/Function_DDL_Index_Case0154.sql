-- @owner: linruichao
-- @testpoint: DROP INDEX 在事务内执行

--建普通表
DROP TABLE if EXISTS test_index_table_154 CASCADE;
create table test_index_table_154(c_int int) partition by range(c_int);
CREATE TABLE test_index_table_154_p1 PARTITION OF test_index_table_154 FOR VALUES FROM (MINVALUE) TO (100);
CREATE TABLE test_index_table_154_p2 PARTITION OF test_index_table_154 FOR VALUES FROM (100) TO (1000);
CREATE TABLE test_index_table_154_p3 PARTITION OF test_index_table_154 FOR VALUES FROM (1000) TO (5000);
CREATE TABLE test_index_table_154_p4 PARTITION OF test_index_table_154 FOR VALUES FROM (5000) TO (10001);

--建索引
drop index if exists index_154_01_p1;
drop index if exists index_154_01_p2;
drop index if exists index_154_01_p3;
drop index if exists index_154_01_p3;
CREATE INDEX index_154_01_p1 ON test_index_table_154_p1 (c_int);
CREATE INDEX index_154_01_p2 ON test_index_table_154_p2 (c_int);
CREATE INDEX index_154_01_p3 ON test_index_table_154_p3 (c_int);
CREATE INDEX index_154_01_p4 ON test_index_table_154_p4 (c_int);
select relname from pg_class where relname like 'index_154_%' order by relname;

--DROP
DO $$
    BEGIN
        EXECUTE 'DROP INDEX IF EXISTS index_154_01_p1';
        EXECUTE 'DROP INDEX IF EXISTS index_154_01_p2';
        EXECUTE 'DROP INDEX IF EXISTS index_154_01_p3';
        EXECUTE 'DROP INDEX IF EXISTS index_154_01_p4';
    END;
$$;
/

select relname from pg_class where relname like 'index_154_%' order by relname;

--清理环境
DROP TABLE if EXISTS test_index_table_154 CASCADE;