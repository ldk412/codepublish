-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例85：验证 jsonb_populate_record 函数对复合域类型的处理
-- Step1：验证填充复合域类型字段
SELECT jsonb_populate_record(null::jb_ordered_pair, '{"x": 0, "y": 1}');
-- 预期结果：返回填充后的复合域类型记录，字段 x 和 y 被正确填充
-- Step2：验证填充复合域类型字段，使用已存在的记录作为目标
SELECT jsonb_populate_record(row(1,2)::jb_ordered_pair, '{"x": 0}');
-- 预期结果：返回填充后的复合域类型记录，字段 x 被正确填充为 0，字段 y 保持原值
-- Step3：验证填充复合域类型字段，使用已存在的记录作为目标
SELECT jsonb_populate_record(row(1,2)::jb_ordered_pair, '{"x": 1, "y": 0}');
-- 预期结果：返回填充后的复合域类型记录，字段 x 和 y 被正确填充

