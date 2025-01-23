-- @owner: linruichao
-- @testpoint:UNUSABLE：列存表设置索引不可用：不支持

--建普通表
DROP TABLE if EXISTS test_index_table_130 CASCADE;
create table test_index_table_130(c_int int);
DO $$
    BEGIN
        FOR i IN 1..10000 LOOP
            INSERT INTO test_index_table_130 VALUES(i);
        END LOOP;
    END;
$$;
/

--建索引
drop index if exists index_130_01;
create index index_130_01 on test_index_table_130(c_int) ;
select relname from pg_class where relname like 'index_130_%' order by relname;


--建临时表
DROP TABLE if EXISTS test_index_table_130 CASCADE;
create temporary table test_index_table_130(c_int int);
DO $$
    BEGIN
        FOR i IN 1..10000 LOOP
            INSERT INTO test_index_table_130 VALUES(i);
        END LOOP;
    END;
$$;
/

--建索引
drop index if exists index_130_01;
create index index_130_01 on test_index_table_130(c_int) ;
select relname from pg_class where relname like 'index_130_%' order by relname;


--清理环境
DROP TABLE if EXISTS test_index_table_130 CASCADE;