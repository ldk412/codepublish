-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON 数组长度
--获取数组长度，成功
SELECT json_array_length('[1,2,3,{"f1":1,"f2":[5,6]},4]');

--空数组长度为 0，成功
SELECT json_array_length('[]');

--尝试获取非数组的 JSON 对象的长度，失败
--SELECT json_array_length('{"f1":1,"f2":[5,6]}');

--尝试获取非数组的 JSON 值的长度，失败
--SELECT json_array_length('4');
