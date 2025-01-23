-- @testpoint: 调用函数，不添加分隔符，使用参数名 参数值格式按顺序传递，合理报错
-- @owner: fanfada
drop function if exists func_add_sql014;
create function func_add_sql014(num1 integer, num2 integer) returns integer
    language plpgsql as
$$
begin
    return num1 + num2;
end;
$$;
/
--调用函数，使用参数名 参数值格式按顺序传递，合理报错
select func_add_sql014(num1 1, num2 3);
drop function func_add_sql014;
