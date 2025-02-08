-- @testpoint: Regress, Function, Misc_Functions
-- @owner: lijing3

-- 测试时区名称
select * from (select (pg_timezone_names()).name) ptn where name='UTC' limit 1; -- 预期结果：成功，返回 'UTC'