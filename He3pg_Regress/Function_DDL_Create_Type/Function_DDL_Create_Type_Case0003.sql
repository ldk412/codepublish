-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例3: 测试创建和删除“壳类型”。预期结果：成功
--Step1: 创建壳类型shell
CREATE TYPE shell;

--Step2: 删除壳类型shell
DROP TYPE shell;

--Step3: 创建一个壳类型供pg_dump测试使用
CREATE TYPE myshell;



