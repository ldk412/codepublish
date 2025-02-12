-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例35: 测试域在PL/pgSQL中的类型修饰符强制。预期结果：成功
--Step1: 创建域
CREATE DOMAIN mynums AS NUMERIC(4,2)[1];

--Step2: 创建PL/pgSQL函数
CREATE FUNCTION array_elem_check(numeric) RETURNS numeric AS $$
DECLARE x mynums;
BEGIN
    x[1] := $1;
    RETURN x[1];
END$$ LANGUAGE plpgsql;

--Step3: 测试函数（部分应失败）
SELECT array_elem_check(121.00); -- 失败，超出类型修饰符范围
SELECT array_elem_check(1.23456);



