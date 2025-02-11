-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例40: 清理测试表和域（数组级别的域约束）。预期结果：成功
--Step1: 删除表
DROP TABLE op;

--Step2: 删除域
DROP DOMAIN orderedpair CASCADE;



