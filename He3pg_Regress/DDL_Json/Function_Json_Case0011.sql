-- @testpoint: Regress, Function, Json
-- @owner: zhangtao
--用例描述：测试 JSON 非数字输出
--将 NaN 转换为 JSON，成功
SELECT row_to_json(q)
FROM (SELECT 'NaN'::float8 AS "float8field") q;

--将 Infinity 转换为 JSON，成功
SELECT row_to_json(q)
FROM (SELECT 'Infinity'::float8 AS "float8field") q;

--将 -Infinity 转换为 JSON，成功
SELECT row_to_json(q)
FROM (SELECT '-Infinity'::float8 AS "float8field") q;
