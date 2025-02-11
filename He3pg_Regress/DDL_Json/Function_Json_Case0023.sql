-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON 类型检查
--检查不同 JSON 值的类型，成功
SELECT value, json_typeof(value)
FROM (VALUES
          (json '123.4'),       -- 数字类型
          (json '-1'),          -- 数字类型
          (json '"foo"'),       -- 字符串类型
          (json 'true'),        -- 布尔类型
          (json 'false'),       -- 布尔类型
          (json 'null'),        -- null 类型
          (json '[1, 2, 3]'),   -- 数组类型
          (json '[]'),          -- 空数组类型
          (json '{"x":"foo", "y":123}'), -- 对象类型
          (json '{}'),          -- 空对象类型
          (NULL::json)          -- null 类型
     ) AS data(value);
