-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON 构造函数
--使用 json_build_array 构造 JSON 数组，成功
SELECT json_build_array('a',1,'b',1.2,'c',true,'d',null,'e',json '{"x": 3, "y": [1,2,3]}');

--使用 json_build_array 构造 JSON 数组，成功
SELECT json_build_array('a', NULL);

--使用 json_build_array 构造 JSON 数组，成功
SELECT json_build_array(VARIADIC NULL::text[]);

--使用 json_build_array 构造 JSON 数组，成功
SELECT json_build_array(VARIADIC '{}'::text[]);

--使用 json_build_array 构造 JSON 数组，成功
SELECT json_build_array(VARIADIC '{a,b,c}'::text[]);

--使用 json_build_array 构造 JSON 数组，成功
SELECT json_build_array(VARIADIC ARRAY['a', NULL]::text[]);

--使用 json_build_array 构造 JSON 数组，成功
SELECT json_build_array(VARIADIC '{1,2,3,4}'::text[]);

--使用 json_build_array 构造 JSON 数组，成功
SELECT json_build_array(VARIADIC '{1,2,3,4}'::int[]);

--使用 json_build_array 构造 JSON 数组，成功
SELECT json_build_array(VARIADIC '{{1,4},{2,5},{3,6}}'::int[][]);

--使用 json_build_object 构造 JSON 对象，成功
SELECT json_build_object('a',1,'b',1.2,'c',true,'d',null,'e',json '{"x": 3, "y": [1,2,3]}');

--嵌套使用 json_build_object 构造 JSON 对象，成功
SELECT json_build_object(
               'a', json_build_object('b',false,'c',99),
               'd', json_build_object('e',array[9,8,7]::int[],
                                      'f', (SELECT row_to_json(r) FROM (SELECT relkind, oid::regclass AS name FROM pg_class WHERE relname = 'pg_class') r))
       );

--错误：键不能是数组
--SELECT json_build_object('{a,b,c}'::text[]);

--错误：键不能是数组
--SELECT json_build_object('{a,b,c}'::text[], '{d,e,f}'::text[]);

--错误：键值对数量不匹配
--SELECT json_build_object('a', 'b', 'c');

--错误：键不能为 NULL
--SELECT json_build_object(NULL, 'a');

--正确：值可以为 NULL
SELECT json_build_object('a', NULL);

--正确：空参数
SELECT json_build_object(VARIADIC NULL::text[]);

--正确：空参数
SELECT json_build_object(VARIADIC '{}'::text[]);

--错误：键值对数量不匹配
--SELECT json_build_object(VARIADIC '{a,b,c}'::text[]);

--正确：值可以为 NULL
SELECT json_build_object(VARIADIC ARRAY['a', NULL]::text[]);

--错误：键不能为 NULL
--SELECT json_build_object(VARIADIC ARRAY[NULL, 'a']::text[]);

--正确：空参数
SELECT json_build_object(VARIADIC '{1,2,3,4}'::text[]);

--正确：空参数
SELECT json_build_object(VARIADIC '{1,2,3,4}'::int[]);

--正确：空参数
SELECT json_build_object(VARIADIC '{{1,4},{2,5},{3,6}}'::int[][]);

--构造空数组，成功
SELECT json_build_array();

--构造空对象，成功
SELECT json_build_object();

--确保键被正确引用，成功
SELECT json_build_object(1,2);

--错误：键必须是标量且不能为 NULL
--SELECT json_build_object(null,2);

--错误：键必须是标量且不能为 NULL
--SELECT json_build_object(r,2) FROM (SELECT 1 AS a, 2 AS b) r;

--错误：键必须是标量且不能为 NULL
--SELECT json_build_object(json '{"a":1,"b":2}', 3);

--错误：键必须是标量且不能为 NULL
--SELECT json_build_object('{1,2,3}'::int[], 3);
