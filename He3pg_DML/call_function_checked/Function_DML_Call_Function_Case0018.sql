--  @testpoint:调用函数，对于非重载的函数，参数列表包含出参，出参传入常量
-- @owner: fanfada
drop function if exists func_increment_sql001(num1 in integer, num2 in integer, res out integer);
--创建带出参的函数
create function func_increment_sql001(num1 in integer, num2 in integer, res out integer) returns integer
    language plpgsql as
$$
begin
    res := num1 + num2;
end;
$$;
/
--查询func_increment_sql001为非重载的函数
select proname from pg_proc where proname = 'func_increment_sql001';

--出参传入常量
SELECT * FROM func_increment_sql001(5, 3) AS result;

drop function func_increment_sql001;
