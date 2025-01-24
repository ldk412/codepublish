-- @owner: linruichao
-- @testpoint:  create index:table_name：列存普通表的index：success

--删表
drop table if exists test_index_table_015 cascade;
create table test_index_table_015(id int);

--插入数据
DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 1..2000 LOOP
                INSERT INTO test_index_table_015 VALUES (i);
            END LOOP;
    END;
$$;
/

--建同义词
explain select * from test_index_table_015 where id = 6541;

--创建索引
drop index if exists index_015;
create index index_015 on test_index_table_015(id);
explain select * from test_index_table_015 where id = 6541;
select relname from pg_class where relname='index_015';

--清理数据
drop index if exists index_015;
drop table if exists test_index_table_015 cascade;