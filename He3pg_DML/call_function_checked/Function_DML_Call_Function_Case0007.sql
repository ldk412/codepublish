--  @testpoint:调用函数，使用:=分隔符，将参数名和参数值隔开，任意顺序排列
-- @owner: fanfada
drop function if exists func_add_sql008;
create function func_add_sql008(num1 integer, num2 integer) returns integer as
$$
begin
    return num1 + num2;
end;

$$ language plpgsql;
/
--调用函数，参数任意顺序排列
select func_add_sql008(num2:=10, num1:=30);
drop function func_add_sql008;
