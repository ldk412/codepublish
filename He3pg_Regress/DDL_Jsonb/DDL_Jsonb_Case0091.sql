-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例91：验证jsonb_to_record和jsonb_to_recordset函数的基本功能
-- Step1: 验证jsonb_to_record函数是否可以正确将JSONB对象转换为指定的记录结构
SELECT * FROM jsonb_to_record('{"a":1,"b":"foo","c":"bar"}') AS x(a int, b text, d text);
-- 预期结果：返回a=1, b="foo"，d为NULL（因为JSON中没有d字段）
-- Step2: 验证jsonb_to_recordset函数是否可以正确将JSONB数组转换为记录集
SELECT * FROM jsonb_to_recordset('[{"a":1,"b":"foo","d":false},{"a":2,"b":"bar","c":true}]') AS x(a int, b text, c boolean);
-- 预期结果：返回两条记录，分别对应JSON数组中的两个对象
-- Step3: 验证jsonb_to_record函数对嵌套JSONB对象的处理
SELECT *, c IS NULL AS c_is_null FROM jsonb_to_record('{"a":1, "b":{"c":16, "d":2}, "x":8, "ca": ["1 2", 3], "ia": [[1,2],[3,4]], "r": {"a": "aaa", "b": 123}}'::jsonb) AS t(a int, b jsonb, c text, x int, ca char(5)[], ia int[][], r jbpop);
-- 预期结果：返回记录，其中c_is_null为TRUE（因为JSON中没有c字段）
-- Step4: 验证jsonb_to_recordset函数对嵌套JSONB对象的处理
SELECT *, c IS NULL AS c_is_null FROM jsonb_to_recordset('[{"a":1, "b":{"c":16, "d":2}, "x":8}]'::jsonb) AS t(a int, b jsonb, c text, x int);
-- 预期结果：返回记录，其中c_is_null为TRUE（因为JSON中没有c字段）

