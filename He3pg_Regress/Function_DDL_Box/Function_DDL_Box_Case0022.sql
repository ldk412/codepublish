-- @testpoint: Regress, Function, DDL_Box
-- @owner: lidiankun

--测试用例22: 测试 box 类型的退化情况（线或点）。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 插入退化情况的数据
INSERT INTO BOX_TBL (f1) VALUES ('(2.5, 2.5, 2.5,3.5)');
INSERT INTO BOX_TBL (f1) VALUES ('(3.0, 3.0,3.0,3.0)');



