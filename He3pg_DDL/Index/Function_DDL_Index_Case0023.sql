-- @owner: linruichao
-- @testpoint: USING method：列存表btree索引：success

--删表
drop table if exists test_index_table_023 cascade;
create table test_index_table_023(id int);

--插入数据
DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 1..2000 LOOP
            INSERT INTO test_index_table_023 VALUES (i);
        END LOOP;
    END;
$$;
/

--创建索引
drop index if exists index_023;
create index index_023 on test_index_table_023 using btree(id);

--清理数据
drop index if exists index_023;
drop table if exists test_index_table_023 cascade;