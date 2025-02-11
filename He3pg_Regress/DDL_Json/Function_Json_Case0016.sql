-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON 的边界情况
--测试各种边界情况，成功
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json -> NULL::text;
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json -> NULL::int;
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json -> 1;
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json -> -1;
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json -> 'z';
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json -> '';
SELECT '[{"b": "c"}, {"b": "cc"}]'::json -> 1;
SELECT '[{"b": "c"}, {"b": "cc"}]'::json -> 3;
SELECT '[{"b": "c"}, {"b": "cc"}]'::json -> 'z';
SELECT '{"a": "c", "b": null}'::json -> 'b';
SELECT '"foo"'::json -> 1;
SELECT '"foo"'::json -> 'z';

SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json ->> NULL::text;
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json ->> NULL::int;
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json ->> 1;
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json ->> 'z';
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::json ->> '';
SELECT '[{"b": "c"}, {"b": "cc"}]'::json ->> 1;

