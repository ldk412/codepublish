-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON 中的空值处理
CREATE TEMP TABLE test_json (
                                json_type text,
                                test_json json
);
INSERT INTO test_json VALUES
                          ('scalar','"a scalar"'),
                          ('array','["zero", "one","two",null,"four","five", [1,2,3],{"f1":9}]'),
                          ('object','{"field1":"val1","field2":"val2","field3":null, "field4": 4, "field5": [1,2,3], "field6": {"f1":9}}');



--测试 JSON 中的空值，成功
SELECT (test_json -> 'field3') IS NULL AS expect_false
FROM test_json
WHERE json_type = 'object';

SELECT (test_json ->> 'field3') IS NULL AS expect_true
FROM test_json
WHERE json_type = 'object';

SELECT (test_json -> 3) IS NULL AS expect_false
FROM test_json
WHERE json_type = 'array';

SELECT (test_json ->> 3) IS NULL AS expect_true
FROM test_json
WHERE json_type = 'array';
