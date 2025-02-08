-- @testpoint: Regress, Function, Misc_Functions
-- @owner: lijing3
-- 测试 pg_ls_dir() 函数
-- 测试当前目录下的文件
select * from (select pg_ls_dir('.') a) a where a = 'base' limit 1; -- 预期结果：可能成功，取决于当前目录