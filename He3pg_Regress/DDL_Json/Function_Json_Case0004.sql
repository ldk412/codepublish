-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 
--用例描述：测试 JSON 对象
--空对象，成功
SELECT '{}'::json;

--无值的对象，失败
--SELECT '{"abc"}'::json;

--普通对象，成功
SELECT '{"abc":1}'::json;

--键不是字符串的对象，失败
--SELECT '{1:"abc"}'::json;

--使用错误分隔符的对象，失败
--SELECT '{"abc",1}'::json;

--使用完全错误分隔符的对象，失败
--SELECT '{"abc"=1}'::json;

--使用另一个错误分隔符的对象，失败
--SELECT '{"abc"::1}'::json;

--嵌套对象，成功
SELECT '{"abc":1,"def":2,"ghi":[3,4],"hij":{"klm":5,"nop":[6]}}'::json;

--冒号位置错误的对象，失败
--SELECT '{"abc":1:2}'::json;

--无值的对象，失败
--SELECT '{"abc":1,3}'::json;