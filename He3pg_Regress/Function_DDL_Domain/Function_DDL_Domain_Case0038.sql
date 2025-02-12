-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例38: 测试数组级别的域约束在表中的应用。预期结果：成功
--Step1: 创建使用域的表
CREATE TABLE op (f1 orderedpair);

--Step2: 插入数据（部分应失败）
INSERT INTO op VALUES (ARRAY[1,2]); -- 成功
INSERT INTO op VALUES (ARRAY[2,1]); -- 失败



