-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例79: 测试域在PL/pgSQL中的约束强制。预期结果：成功
--Step1: 创建域
CREATE DOMAIN di AS INT;

--Step2: 创建PL/pgSQL函数
CREATE FUNCTION dom_check(int) RETURNS di AS $$
DECLARE d di;
BEGIN
    d := $1;
    RETURN d;
END$$ LANGUAGE plpgsql IMMUTABLE;

--Step3: 测试函数
SELECT dom_check(0); -- 成功



