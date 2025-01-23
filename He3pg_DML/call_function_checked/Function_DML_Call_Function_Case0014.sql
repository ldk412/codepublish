-- @testpoint: 调用函数，使用参数值:=参数名，按顺序传递，合理报错
-- @owner: fanfada

drop function if exists func_add_sql015;
create function func_add_sql015(num1 integer, num2 integer) returns integer
    language plpgsql as
$$
begin
    return num1 + num2;
end;
$$;
/
--调用函数，使用参数值:=参数名，按参数按顺序传递,合理报错
select func_add_sql015(1:=num1 , 3:=num2);
drop function func_add_sql015;
