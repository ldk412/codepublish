-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例52: 测试域在数组的复合类型上的更新和查询。预期结果：成功
--Step1: 查询表数据
SELECT * FROM dcomptable;

--Step2: 更新数组元素
UPDATE dcomptable SET d1[2] = ROW(d1[2].i, d1[2].r) WHERE dcomptable.d1[2]=null;

--Step3: 查询更新后的数据
SELECT * FROM dcomptable;



