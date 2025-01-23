-- @testpoint: 调用函数，使用:!=分隔符，将参数名和参数值隔开，按顺序传递，合理报错
-- @owner: fanfada
drop function if exists func_add_sql013;
create function func_add_sql013(num1 integer, num2 integer) returns integer
    language plpgsql as
$$
begin
    return num1 + num2;
end;
$$;
/
--调用函数，使用:!=分隔符，参数按顺序传递，合理报错
select func_add_sql013(num1:=1, num2:=3);
drop function func_add_sql013;
