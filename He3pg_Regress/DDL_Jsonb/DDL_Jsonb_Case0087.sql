-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例87：验证 jsonb_populate_recordset 函数对匿名记录类型的处理
-- Step1：验证填充匿名记录类型的记录集
SELECT jsonb_populate_recordset(null::record, '[{"x": 0, "y": 1}]');
-- 预期结果：返回填充后的记录集，每条记录的字段 x 和 y 被正确填充
-- Step2：验证填充匿名记录类型的记录集，使用已存在的记录作为目标
SELECT jsonb_populate_recordset(row(1,2), '[{"f1": 0, "f2": 1}]');
-- 预期结果：返回填充后的记录集，每条记录的字段 f1 和 f2 被正确填充
-- Step3：验证填充匿名记录类型的记录集，包含多个记录
SELECT i, jsonb_populate_recordset(row(i,50), '[{"f1":"42"},{"f2":"43"}]')
FROM (VALUES (1),(2)) v(i);
-- 预期结果：返回填充后的记录集，每条记录的字段 f1 和 f2 被正确填充，i 为外部提供的值
-- Step4：验证填充匿名记录类型的记录集，指定字段类型
SELECT * FROM jsonb_populate_recordset(null::record, '[{"x": 776}]') AS (x int, y int);
-- 预期结果：返回填充后的记录集，每条记录的字段 x 被正确填充为 776，字段 y 保持默认值

