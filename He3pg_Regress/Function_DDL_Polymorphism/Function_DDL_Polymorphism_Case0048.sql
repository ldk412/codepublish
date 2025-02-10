-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例48: 测试多态性函数的默认参数和混合参数。预期结果：成功
--Step 1: 使用测试用例47中的函数
--Step 2: 测试函数
SELECT dfunc('a'::text, flag := false);
SELECT dfunc('a'::text, 'b'::text, flag := true);



