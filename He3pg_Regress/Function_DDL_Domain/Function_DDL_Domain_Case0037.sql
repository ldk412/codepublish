-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例37: 测试数组级别的域约束。预期结果：成功
--Step1: 创建域
CREATE DOMAIN orderedpair AS INT[2] CHECK (VALUE[1] < VALUE[2]);

--Step2: 测试显式强制转换
SELECT ARRAY[1,2]::orderedpair; -- 成功
SELECT ARRAY[2,1]::orderedpair; -- 失败



