-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例4: 测试域的运算符继承。预期结果：成功
--Step1: 测试字符串连接和数值加法
SELECT testtext || testvarchar AS concat, testnumeric + 42 AS sum
FROM basictest;



