-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例66：验证 jsonb_populate_record 函数对自定义类型 jbpop 的处理
-- 用例描述：验证 jsonb_populate_record 函数是否可以正确填充自定义类型 jbpop 的字段
-- Step1：验证使用 NULL 作为目标记录
SELECT * FROM jsonb_populate_record(NULL::jbpop,'{"a":"blurfl","x":43.2}') q;
-- 预期结果：返回填充后的记录，字段 a 被设置为 "blurfl"，其他字段保持默认值
-- Step2：验证使用已存在的记录作为目标
SELECT * FROM jsonb_populate_record(row('x',3,'2012-12-31 15:30:56')::jbpop,'{"a":"blurfl","x":43.2}') q;
-- 预期结果：返回填充后的记录，字段 a 被设置为 "blurfl"，其他字段保持原值

