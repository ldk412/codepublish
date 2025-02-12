-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON 对象构造
--构造对象，成功
SELECT json_object('{a,b,c,"d e f"}','{1,2,3,"a b c"}');


--错误：键值对数量不匹配
--SELECT json_object('{a,b,c}');

--错误：键值对数量不匹配
--SELECT json_object('{{a},{b}}');

--错误：键值对数量不匹配
--SELECT json_object('{{a,b,c},{b,c,d}}');

--错误：键值对数量不匹配
--SELECT json_object('{{{a,b},{c,d}},{{b,c},{d,e}}}}');

--错误：键值对数量不匹配
--SELECT json_object('{{a,1},{b,2},{3,NULL},{"d e f","a b c"}}', '{{a,1},{b,2},{3,NULL},{"d e f","a b c"}}');

--错误：键值对数量不匹配
--SELECT json_object('{a,b,c,"d e f",g}','{1,2,3,"a b c"}');

--错误：键值对数量不匹配
--SELECT json_object('{a,b,c,"d e f"}','{1,2,3,"a b c",g}');

--错误：键不能为 NULL
--SELECT json_object('{a,b,NULL,"d e f"}','{1,2,3,"a b c"}');


