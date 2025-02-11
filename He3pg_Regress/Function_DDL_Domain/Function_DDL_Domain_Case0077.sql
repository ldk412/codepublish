-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例77: 测试数组级别的域约束的更新和查询。预期结果：成功
--Step1: 查询表数据
SELECT * FROM op;

--Step2: 更新数组元素
UPDATE op SET f1[2] = 3 WHERE op.f1[1]=1;

--Step3: 查询更新后的数据
SELECT * FROM op;



