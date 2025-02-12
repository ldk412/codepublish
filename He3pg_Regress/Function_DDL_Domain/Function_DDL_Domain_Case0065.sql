-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例65: 测试ALTER DOMAIN .. CONSTRAINT ..。预期结果：成功
--Step1: 创建域
CREATE DOMAIN con AS INTEGER;

--Step2: 创建使用域的表
CREATE TABLE domcontest (col1 con);

--Step3: 插入数据
INSERT INTO domcontest VALUES (1);
INSERT INTO domcontest VALUES (2);

--Step4: 添加约束（应失败，因为表中存在违反约束的数据）
ALTER DOMAIN con ADD CONSTRAINT t CHECK (VALUE < 1); -- 失败

--Step5: 添加约束
ALTER DOMAIN con ADD CONSTRAINT t CHECK (VALUE < 34);
ALTER DOMAIN con ADD CHECK (VALUE > 0);

--Step6: 插入数据（部分应失败）
INSERT INTO domcontest VALUES (-5); -- 失败
INSERT INTO domcontest VALUES (42); -- 失败
INSERT INTO domcontest VALUES (5);

--Step7: 删除约束
ALTER DOMAIN con DROP CONSTRAINT t;

--Step8: 插入数据
INSERT INTO domcontest VALUES (-5); -- 失败
INSERT INTO domcontest VALUES (42);

--Step9: 删除不存在的约束（应失败）
ALTER DOMAIN con DROP CONSTRAINT nonexistent;

--Step10: 删除不存在的约束（忽略错误）
ALTER DOMAIN con DROP CONSTRAINT IF EXISTS nonexistent;





