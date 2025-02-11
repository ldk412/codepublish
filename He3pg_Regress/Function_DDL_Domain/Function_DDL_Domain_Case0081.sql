-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例81: 清理测试函数和域（PL/pgSQL中的约束强制）。预期结果：成功
--Step1: 删除函数
DROP FUNCTION dom_check(int);

--Step2: 删除域
DROP DOMAIN di CASCADE;



