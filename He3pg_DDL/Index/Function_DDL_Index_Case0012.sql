-- @owner: linruichao
-- @testpoint:  create index:table_name：行存global临时表的index：success

--删表
drop table if exists test_index_table_01 cascade;
create global TEMPORARY table test_index_table_01(id int);

--插入数据
DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 1..10000 LOOP
            INSERT INTO test_index_table_01 VALUES (i);
        END LOOP;
    END;
$$;
/

--建同义词
explain select * from test_index_table_01 where id = 1;

--创建索引
drop index if exists schema_index_01;
create index schema_index_01 on test_index_table_01(id);
explain select * from test_index_table_01 where id = 1;

--清理数据
drop index if exists schema_index_01;
drop table if exists test_index_table_01 cascade;