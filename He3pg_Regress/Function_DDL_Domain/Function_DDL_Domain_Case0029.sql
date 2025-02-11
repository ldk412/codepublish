-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例29: 测试ALTER DOMAIN .. CONSTRAINT .. NOT VALID。预期结果：成功
--Step1: 创建域
CREATE DOMAIN things AS INT;

--Step2: 创建使用域的表
CREATE TABLE thethings (stuff things);

--Step3: 插入数据
INSERT INTO thethings (stuff) VALUES (55);

--Step4: 添加约束（不立即验证）
ALTER DOMAIN things ADD CONSTRAINT meow CHECK (VALUE < 11) NOT VALID;

--Step5: 验证约束
ALTER DOMAIN things VALIDATE CONSTRAINT meow; --应失败

--Step6: 更新数据
UPDATE thethings SET stuff = 10 WHERE thethings.stuff=55;

--Step7: 验证约束
ALTER DOMAIN things VALIDATE CONSTRAINT meow;



