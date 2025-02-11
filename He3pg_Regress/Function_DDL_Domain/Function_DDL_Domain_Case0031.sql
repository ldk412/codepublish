-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例31: 测试ALTER DOMAIN .. CONSTRAINT ..在PL/pgSQL中的应用。预期结果：成功
--Step1: 创建域
CREATE DOMAIN posint AS INT CHECK (VALUE > 0);

--Step2: 创建PL/pgSQL函数
CREATE FUNCTION doubledecrement(p1 posint) RETURNS posint AS $$
DECLARE v posint := 1;
BEGIN
    v := p1 - 1;
    RETURN v - 1;
END$$ LANGUAGE plpgsql;

--Step3: 测试函数（部分应失败）
SELECT doubledecrement(NULL); --成功
SELECT doubledecrement(0); -- 失败，违反约束
SELECT doubledecrement(1); -- 失败，返回值违反约束
SELECT doubledecrement(2); -- 失败，返回值违反约束
SELECT doubledecrement(3); -- 成功



