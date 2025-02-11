-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例15: 清理测试表和类型（数组的复合类型）。预期结果：成功
--Step1: 删除表
DROP TABLE dcomptable;

--Step2: 删除类型和域
DROP TYPE comptype CASCADE;



