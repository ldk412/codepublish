-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例36: 清理测试函数和域（PL/pgSQL中的类型修饰符强制）。预期结果：成功
--Step1: 删除函数
DROP FUNCTION array_elem_check(numeric);

--Step2: 删除域
DROP DOMAIN mynums CASCADE;



