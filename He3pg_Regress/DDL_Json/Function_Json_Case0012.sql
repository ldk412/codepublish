-- @testpoint: Regress, Function, Json
-- @owner: zhangtao
--用例描述：测试 JSON 输入
--将 JSON 对象作为输入，成功
SELECT row_to_json(q)
FROM (SELECT '{"a":1,"b": [2,3,4,"d","e","f"],"c":{"p":1,"q":2}}'::json AS "jsonfield") q;


