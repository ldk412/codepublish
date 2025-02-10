-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例90：验证 jsonb_populate_recordset 函数对错误记录类型的处理
-- Step1：验证填充错误记录类型
select * from jsonb_populate_recordset(row(0::int),'[{"a":"1","b":"2"},{"a":"3"}]') q (a text, b text);
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step2：验证填充错误记录类型，使用已存在的记录作为目标
select * from jsonb_populate_recordset(row(0::int,0::int),'[{"a":"1","b":"2"},{"a":"3"}]') q (a text, b text);
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step3：验证填充错误记录类型，使用已存在的记录作为目标
select * from jsonb_populate_recordset(row(0::int,0::int,0::int),'[{"a":"1","b":"2"},{"a":"3"}]') q (a text, b text);
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step4：验证填充错误记录类型，使用已存在的记录作为目标
select * from jsonb_populate_recordset(row(1000000000::int,50::int),'[{"b":"2"},{"a":"3"}]') q (a text, b text);
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
