-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例54: 测试域在数组上的应用。预期结果：成功
--Step1: 创建域
CREATE DOMAIN posint AS INT CHECK (VALUE > 0);

--Step2: 创建使用域的表
CREATE TABLE pitable (f1 posint[]);

--Step3: 插入数据（部分应失败）
INSERT INTO pitable VALUES (ARRAY[42]); -- 成功
INSERT INTO pitable VALUES (ARRAY[-1]); -- 失败，违反约束
INSERT INTO pitable VALUES ('{0}'); -- 失败，违反约束



