-- @testpoint: 参数列表中仅出现参数值,参数值的排列顺序和函数定义时不一致，合理报错
-- @owner: fanfada
drop function if exists func_add_sql018;
create function func_add_sql018(num1 integer, num2 char) returns INTEGER
    language plpgsql as
$$
begin
    return (num1, num2);
end;
$$;
/
--调用函数，参数顺序和定义函数时不一致
select func_add_sql018('hello', 99);
drop function func_add_sql018;
