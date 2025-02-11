-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON 提取函数
--创建临时表 test_json，成功
CREATE TEMP TABLE test_json (
       json_type text,
       test_json json
);

--插入测试数据，成功
INSERT INTO test_json VALUES
                          ('scalar', '"a scalar"'),
                          ('array', '["zero", "one","two",null,"four","five", [1,2,3],{"f1":9}]'),
                          ('object', '{"field1":"val1","field2":"val2","field3":null, "field4": 4, "field5": [1,2,3], "field6": {"f1":9}}');

--提取 JSON 数据，成功
SELECT test_json -> 'x'
FROM test_json
WHERE json_type = 'scalar';

SELECT test_json -> 'x'
FROM test_json
WHERE json_type = 'array';

SELECT test_json -> 'x'
FROM test_json
WHERE json_type = 'object';

SELECT test_json -> 'field2'
FROM test_json
WHERE json_type = 'object';

SELECT test_json ->> 'field2'
FROM test_json
WHERE json_type = 'object';

SELECT test_json -> 2
FROM test_json
WHERE json_type = 'scalar';

SELECT test_json -> 2
FROM test_json
WHERE json_type = 'array';

SELECT test_json -> -1
FROM test_json
WHERE json_type = 'array';

SELECT test_json -> 2
FROM test_json
WHERE json_type = 'object';

SELECT test_json ->> 2
FROM test_json
WHERE json_type = 'array';

SELECT test_json ->> 6 FROM test_json WHERE json_type = 'array';
SELECT test_json ->> 7 FROM test_json WHERE json_type = 'array';

SELECT test_json ->> 'field4' FROM test_json WHERE json_type = 'object';
SELECT test_json ->> 'field5' FROM test_json WHERE json_type = 'object';
SELECT test_json ->> 'field6' FROM test_json WHERE json_type = 'object';

--清理环境
Drop TABLE test_json