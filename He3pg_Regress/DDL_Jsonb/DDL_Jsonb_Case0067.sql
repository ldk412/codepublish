-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例67：验证 jsonb_populate_record 函数对自定义类型 jbpop 的数组字段处理
-- 用例描述：验证 jsonb_populate_record 函数是否可以正确填充自定义类型 jbpop 的数组字段
-- Step1：验证使用 NULL 作为目标记录，填充数组字段
SELECT * FROM jsonb_populate_record(NULL::jbpop,'{"a":"blurfl","x":43.2}') q;
-- 预期结果：返回填充后的记录，字段 a 被设置为 "blurfl"，其他字段保持默认值
-- Step2：验证使用已存在的记录作为目标，填充数组字段
SELECT * FROM jsonb_populate_record(row('x',3,'2012-12-31 15:30:56')::jbpop,'{"a":"blurfl","x":43.2}') q;
-- 预期结果：返回填充后的记录，字段 a 被设置为 "blurfl"，其他字段保持原值
-- Step3：验证填充数组字段
SELECT * FROM jsonb_populate_record(NULL::jbpop,'{"a":[100,200,false],"x":43.2}') q;
-- 预期结果：返回填充后的记录，字段 a 被设置为数组 [100,200,false]，其他字段保持默认值
-- Step4：验证填充数组字段，使用已存在的记录作为目标
SELECT * FROM jsonb_populate_record(row('x',3,'2012-12-31 15:30:56')::jbpop,'{"a":[100,200,false],"x":43.2}') q;
-- 预期结果：返回填充后的记录，字段 a 被设置为数组 [100,200,false]，其他字段保持原值
-- Step5：验证填充不存在的键
SELECT * FROM jsonb_populate_record(row('x',3,'2012-12-31 15:30:56')::jbpop,'{"c":[100,200,false],"x":43.2}') q;
-- 预期结果：返回填充后的记录，字段 c 被设置为数组 [100,200,false]，字段 x 被设置为 43.2，其他字段保持原值
-- Step6：验证填充空的 JSONB 数据
SELECT * FROM jsonb_populate_record(row('x',3,'2012-12-31 15:30:56')::jbpop, '{}') q;
-- 预期结果：返回原始记录，没有字段被修改

