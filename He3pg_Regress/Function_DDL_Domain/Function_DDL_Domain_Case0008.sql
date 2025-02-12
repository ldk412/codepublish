-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例8: 测试域在数组类型上的更新和查询。预期结果：成功
--Step1: 查询表数据
SELECT * FROM domarrtest;

--Step2: 更新数组元素
UPDATE domarrtest SET testint4arr[1] = testint4arr[1] + 1 WHERE testchar4arr IS NULL;

--Step3: 查询更新后的数据
SELECT * FROM domarrtest WHERE testchar4arr IS NULL;



