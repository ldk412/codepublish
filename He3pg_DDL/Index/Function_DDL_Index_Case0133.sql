-- @owner: linruichao
-- @testpoint: UNUSABLE：设置gist索引不可用

--建表
DROP TABLE if EXISTS test_index_table_133 CASCADE;
create table test_index_table_133(c_point point);

DO $$
    BEGIN
        FOR i IN 1..10000 LOOP
            insert into test_index_table_133 values(point(i,i));
        END LOOP;
    END;
$$;
/


--建索引
drop index if exists index_133_01;
create index index_133_01 on test_index_table_133 using gist(c_point) ;
select relname from pg_class where relname like 'index_133_%' order by relname;
explain select * from test_index_table_133 where c_point <^ point(50,50);

--清理环境
DROP TABLE if EXISTS test_index_table_133 CASCADE;