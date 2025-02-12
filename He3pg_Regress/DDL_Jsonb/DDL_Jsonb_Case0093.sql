-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例93：验证jsonb_to_record函数对多维数组的处理
-- Step1: 验证jsonb_to_record函数对一维数组的处理
SELECT * FROM jsonb_to_record('{"ia2": [1, 2, 3]}') AS x(ia2 int[][]);
-- 预期结果：返回ia2数组，包含[1, 2, 3]
-- Step2: 验证jsonb_to_record函数对二维数组的处理
SELECT * FROM jsonb_to_record('{"ia2": [[1, 2], [3, 4]]}') AS x(ia2 int4[][]);
-- 预期结果：返回ia2数组，包含[[1, 2], [3, 4]]
-- Step3: 验证jsonb_to_record函数对三维数组的处理
SELECT * FROM jsonb_to_record('{"ia2": [[[1], [2], [3]]]}') AS x(ia2 int4[][]);
-- 预期结果：返回ia2数组，包含[[[1], [2], [3]]]

