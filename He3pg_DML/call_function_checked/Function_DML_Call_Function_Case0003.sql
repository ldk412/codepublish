--  @testpoint:带schema，按参数值传递,调用函数（schema不存在，合理报错）
-- @owner: fanfada
drop FUNCTION if EXISTS func_add_sql003;
CREATE FUNCTION func_add_sql003(num1 integer, num2 integer) RETURNS integer LANGUAGE plpgsql
AS $$
BEGIN
RETURN num1 + num2;
END;
$$;
/
--schema不存在，合理报错
select hs.func_add_sql003(1, 3);
drop FUNCTION func_add_sql003;
