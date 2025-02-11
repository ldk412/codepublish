-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例87: 测试域在复合类型上的更新和查询。预期结果：成功
--Step1: 查询表数据
SELECT * FROM dcomptable;

--Step2: 更新复合类型字段
UPDATE dcomptable SET d1.r = (d1).r + 1 WHERE (d1).i > 0;

--Step3: 查询更新后的数据
SELECT * FROM dcomptable;



