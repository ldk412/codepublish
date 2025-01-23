-- @owner: linruichao
-- @testpoint: USING method：行存表psort索引：合理报错

--删表
drop table if exists test_index_table_022 cascade;
create table test_index_table_022(id int);

--插入数据
DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 1..2000 LOOP
            INSERT INTO test_index_table_022 VALUES (i);
        END LOOP;
    END;
$$;
/

--创建索引
drop index if exists index_022;
create index index_022 on test_index_table_022 using psort(id);

--清理数据
drop index if exists index_022;
drop table if exists test_index_table_022 cascade;