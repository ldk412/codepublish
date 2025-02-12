-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例80: 测试ALTER DOMAIN添加约束后PL/pgSQL函数的行为。预期结果：成功
--Step1: 添加约束
ALTER DOMAIN di ADD CONSTRAINT pos CHECK (VALUE > 0);

--Step2: 测试函数（应失败）
SELECT dom_check(0); -- 失败，违反约束



