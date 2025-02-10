-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例92: 验证jsonb_to_record函数对不同类型的字段处理
-- Step1: 验证jsonb_to_record函数对NULL值的处理
SELECT * FROM jsonb_to_record('{"ia": null}') AS x(ia _int4);
-- 预期结果：返回ia为NULL
-- Step2: 验证jsonb_to_record函数对整数值的处理
SELECT * FROM jsonb_to_record('{"ia": 123}') AS x(ia _int4);
-- 预期结果：返回ia=123
-- Step3: 验证jsonb_to_record函数对数组值的处理
SELECT * FROM jsonb_to_record('{"ia": [1, "2", null, 4]}') AS x(ia _int4);
-- 预期结果：返回ia数组，包含1, 2, NULL, 4
-- Step4: 验证jsonb_to_record函数对二维数组值的处理
SELECT * FROM jsonb_to_record('{"ia": [[1, 2], [3, 4]]}') AS x(ia _int4);
-- 预期结果：返回ia数组，包含[[1, 2], [3, 4]]
-- Step5: 验证jsonb_to_record函数对不规则数组值的处理
SELECT * FROM jsonb_to_record('{"ia": [[1], 2]}') AS x(ia _int4);
-- 预期结果：返回ia数组，包含[[1], 2]
-- Step6: 验证jsonb_to_record函数对嵌套数组值的处理
SELECT * FROM jsonb_to_record('{"ia": [[1], [2, 3]]}') AS x(ia _int4);
-- 预期结果：返回ia数组，包含[[1], [2, 3]]