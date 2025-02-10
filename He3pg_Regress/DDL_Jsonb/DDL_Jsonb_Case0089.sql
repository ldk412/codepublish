-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例89：验证 jsonb_populate_recordset 函数对复合域类型的处理
-- Step1：验证填充复合域类型的记录集
SELECT jsonb_populate_recordset(null::jb_ordered_pair, '[{"x": 0, "y": 1}]');
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step2：验证填充复合域类型的记录集，使用已存在的记录作为目标
SELECT jsonb_populate_recordset(row(1,2)::jb_ordered_pair, '[{"x": 0}, {"y": 3}]');
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step3：验证填充复合域类型的记录集，包含复杂数据类型
SELECT jsonb_populate_recordset(row(1,2)::jb_ordered_pair, '[{"x": 1, "y": 0}]');
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充

