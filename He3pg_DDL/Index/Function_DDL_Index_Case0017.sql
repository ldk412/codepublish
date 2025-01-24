-- @owner: linruichao
-- @testpoint:  create index:table_name：列存global临时表的index:合理报错

--删表
drop table if exists test_index_table_017 cascade;
create global TEMPORARY table test_index_table_017(id int);

-- 插入数据
DO $$
    DECLARE
        i INT;
    BEGIN
        FOR i IN 1..2000 LOOP
            INSERT INTO test_index_table_017 VALUES (i);
        END LOOP;
    END;
$$;
/

-- 建同义词
explain select * from test_index_table_017 where id = 1;

-- 创建索引
drop index if exists index_016;
create index index_016 on test_index_table_017(id);
explain select * from test_index_table_017 where id = 1;
select relname from pg_class where relname='index_016';

-- 清理数据
drop index if exists index_016;
drop table if exists test_index_table_017 cascade;
