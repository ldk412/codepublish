--  @testpoint:调用函数，对于非重载的函数，参数列表包含出参，出参传入变量,合理报错
-- @owner: fanfada
drop function if exists func_increment_sql004(num1 in integer, num2 in integer, res out integer);
--创建带出参的函数
create function func_increment_sql004(num1 in integer, num2 in integer, res out integer) returns integer
    language plpgsql as
$$
begin
    res := num1 + num2;
end;
$$;
/
--查询func_increment_sql004为非重载的函数
select proname from pg_proc where proname='func_increment_sql004';
--出参传入变量，合理报错
select func_increment_sql004(1,999,'hellotest');
drop FUNCTION func_increment_sql004;
