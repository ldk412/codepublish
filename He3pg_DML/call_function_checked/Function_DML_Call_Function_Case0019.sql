-- @testpoint: 调用函数，对于非重载的函数，参数列表不包含出参
-- @owner: fanfada
drop function if exists func_increment_sql002(num1 in integer, num2 in integer, res out integer);
--创建带出参的函数
create function func_increment_sql002(num1 in integer, num2 in integer, res out integer) returns integer
    language plpgsql as
$$
begin
    res := num1 + num2;
end;
$$;
/
select proname from pg_proc where proname='func_increment_sql002';
--入参传入常量，出参不传值
select func_increment_sql002(1,2);
drop FUNCTION func_increment_sql002;
