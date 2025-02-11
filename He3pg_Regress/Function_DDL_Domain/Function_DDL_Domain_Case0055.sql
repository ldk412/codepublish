-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例55: 测试域在数组上的更新和查询。预期结果：成功
--Step1: 更新数组元素
UPDATE pitable SET f1[1] = f1[1] + 1 WHERE pitable.f1[1]=42;

--Step2: 查询表数据
SELECT * FROM pitable;



