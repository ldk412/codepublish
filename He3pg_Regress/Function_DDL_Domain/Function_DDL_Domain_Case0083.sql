-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例83: 清理测试函数和域（SQL函数在约束中的应用）。预期结果：成功
--Step1: 删除域
DROP DOMAIN inotnull;

--Step2: 删除函数
DROP FUNCTION sql_is_distinct_from(anyelement, anyelement);



