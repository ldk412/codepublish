--  @testpoint:调用函数，只有一个参数，使用=>分隔符，将参数名和参数值隔开
-- @owner: fanfada
drop function if exists func_add_sql012;
create function func_add_sql012(num1 integer) returns integer
    language plpgsql as
$$
begin
    return num1;
end;
$$;
/
--调用函数，使用=>分隔符，分隔参数名和参数值
select func_add_sql012(num1=>30);
drop function func_add_sql012;
