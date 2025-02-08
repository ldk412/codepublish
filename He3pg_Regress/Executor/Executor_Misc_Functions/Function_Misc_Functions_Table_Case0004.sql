-- @testpoint: Regress, Function, Misc_Functions
-- @owner: lijing3
-- 测试 pg_ls_waldir() 函数
-- 测试获取 WAL 文件段大小
select setting as segsize
from pg_settings where name = 'wal_segment_size'
\gset

-- 测试 pg_ls_waldir() 函数
select count(*) > 0 as ok from pg_ls_waldir(); -- 预期结果：true

-- 测试 ProjectSet 以及 FunctionScan
select count(*) > 0 as ok from (select pg_ls_waldir()) ss; -- 预期结果：true

-- 测试未运行到完成的情况
select * from pg_ls_waldir() limit 0; -- 预期结果：无输出

-- 测试限制为 1 的情况
select count(*) > 0 as ok from (select * from pg_ls_waldir() limit 1) ss; -- 预期结果：true

