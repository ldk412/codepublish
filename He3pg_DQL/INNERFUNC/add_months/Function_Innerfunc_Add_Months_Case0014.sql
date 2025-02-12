-- @owner: yuchen
-- @testpoint: 15.创建与系统函数char()相同名字的自定义函数,分别加用户名与不加用户名调用，不支持，合理报错
drop user if exists self_func_042;
create user self_func_042 password 'Xiaxia@123';
create or replace function self_func_042.add_months( x int )
returns int
as $$
begin
    return 520;
end $$ LANGUAGE plpgsql;
-- /
select add_months('2019-03-01',1) from pg_stat_activity;
select self_func_042.add_months(11) from pg_stat_activity;
drop user self_func_042;
