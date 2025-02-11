-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例84: 测试域的重命名。预期结果：成功
--Step1: 创建域
CREATE DOMAIN testdomain1 AS INT;

--Step2: 重命名域
ALTER DOMAIN testdomain1 RENAME TO testdomain2;

--Step3: 再次重命名域
ALTER TYPE testdomain2 RENAME TO testdomain3;

--Step4: 删除域
DROP DOMAIN testdomain3;



