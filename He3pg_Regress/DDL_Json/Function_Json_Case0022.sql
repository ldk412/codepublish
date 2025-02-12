-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON 提取路径的边界情况
--提取路径值，成功
SELECT '{"a": {"b":{"c": "foo"}}}'::json #> '{}';
SELECT '[1,2,3]'::json #> '{}';
SELECT '"foo"'::json #> '{}';
SELECT '42'::json #> '{}';
SELECT 'null'::json #> '{}';
SELECT '{"a": {"b":{"c": "foo"}}}'::json #> array['a'];
SELECT '{"a": {"b":{"c": "foo"}}}'::json #> array['a', null];
SELECT '{"a": {"b":{"c": "foo"}}}'::json #> array['a', ''];
SELECT '{"a": {"b":{"c": "foo"}}}'::json #> array['a','b'];
SELECT '{"a": {"b":{"c": "foo"}}}'::json #> array['a','b','c'];
SELECT '{"a": {"b":{"c": "foo"}}}'::json #> array['a','b','c','d'];
SELECT '{"a": {"b":{"c": "foo"}}}'::json #> array['a','z','c'];
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json #> array['a','1','b'];
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json #> array['a','z','b'];
SELECT '[{"b": "c"}, {"b": "cc"}]'::json #> array['1','b'];
SELECT '[{"b": "c"}, {"b": "cc"}]'::json #> array['z','b'];
SELECT '[{"b": "c"}, {"b": null}]'::json #> array['1','b'];
SELECT '"foo"'::json #> array['z'];
SELECT '42'::json #> array['f2'];
SELECT '42'::json #> array['0'];

--提取路径值并转换为文本，成功
SELECT '{"a": {"b":{"c": "foo"}}}'::json #>> '{}';
SELECT '[1,2,3]'::json #>> '{}';
SELECT '"foo"'::json #>> '{}';
SELECT '42'::json #>> '{}';
SELECT 'null'::json #>> '{}';
SELECT '{"a": {"b":{"c": "foo"}}}'::json #>> array['a'];

