-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例84：验证 jsonb_populate_record 函数对匿名记录类型的处理
-- Step1：验证填充匿名记录类型字段
SELECT jsonb_populate_record(null::record, '{"x": 0, "y": 1}');
-- 预期结果：失败，could not determine row type for result of jsonb_populate_record
-- Step2：验证填充匿名记录类型字段，使用已存在的记录作为目标
SELECT jsonb_populate_record(row(1,2), '{"f1": 0, "f2": 1}');
-- 预期结果：返回填充后的匿名记录，字段 f1 和 f2 被正确填充
-- Step3：验证填充匿名记录类型字段，指定字段类型
SELECT * FROM jsonb_populate_record(null::record, '{"x": 776}') AS (x int, y int);
-- 预期结果：返回填充后的匿名记录，字段 x 被正确填充为 776，字段 y 保持默认值

