-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例92：验证jsonb_to_record函数对不同类型的字段处理
-- Step1: 验证jsonb_to_record函数对NULL值的处理
SELECT * FROM jsonb_to_record('{"ia": null}') AS x(ia _int4);
-- 预期结果：返回ia为NULL
-- Step2: 验证jsonb_to_record函数对数组值的处理
SELECT * FROM jsonb_to_record('{"ia": [1, "2", null, 4]}') AS x(ia _int4);
-- 预期结果：返回ia数组，包含1, 2, NULL, 4
-- Step3: 验证jsonb_to_record函数对二维数组值的处理
SELECT * FROM jsonb_to_record('{"ia": [[1, 2], [3, 4]]}') AS x(ia _int4);
-- 预期结果：返回ia数组，包含[[1, 2], [3, 4]]


