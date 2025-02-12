-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例70: 清理测试函数和域（PL/pgSQL中的约束）。预期结果：成功
--Step1: 删除函数
DROP FUNCTION doubledecrement(posint);

--Step2: 删除域
DROP DOMAIN posint CASCADE;




