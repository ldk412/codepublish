-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例72: 测试域的约束重命名。预期结果：成功
--Step1: 创建域
CREATE DOMAIN testdomain1 AS INT CONSTRAINT unsigned CHECK (VALUE > 0);

--Step2: 重命名约束
ALTER DOMAIN testdomain1 RENAME CONSTRAINT unsigned TO unsigned_foo;

--Step3: 删除约束
ALTER DOMAIN testdomain1 DROP CONSTRAINT unsigned_foo;

--Step4: 删除域
DROP DOMAIN testdomain1;



