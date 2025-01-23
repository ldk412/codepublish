-- @testpoint: 调用函数，不加函数名，合理报错
-- @owner: fanfada
drop function if exists func_add_sql006;
create function func_add_sql006(num1 integer, num2 integer) returns integer
    language plpgsql as
$$
begin
    return num1 + num2;
end;
$$;
/

--不加函数名,未调用函数
select (1, 3);
drop function func_add_sql006;
