-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
-- 测试包含 NULL 的行比较，成功
drop  table if exists test_table;
create temp table test_table (a text, b text);
insert into test_table values ('a', 'b');
insert into test_table select 'a', null from generate_series(1,1000);
insert into test_table values ('b', 'a');
create index on test_table (a,b);
set enable_sort = off;
explain (costs off)
select a,b from test_table where (a,b) > ('a','a') order by a,b;
--清理资源
drop  table if exists test_table;