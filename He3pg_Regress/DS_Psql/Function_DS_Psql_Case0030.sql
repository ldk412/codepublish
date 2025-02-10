-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gexec 命令
create temporary table gexec_test(a int, b text, c date, d float);
select format('create index on gexec_test(%I)', attname)
from pg_attribute
where attrelid = 'gexec_test'::regclass and attnum > 0
order by attnum
\gexec
-- 预期结果：成功，创建索引
-- CREATE INDEX