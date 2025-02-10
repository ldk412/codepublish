-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例86：验证 jsonb_populate_recordset 函数对自定义类型 jbpop 的处理
-- Step1：验证填充自定义类型 jbpop 的记录集
SELECT * FROM jsonb_populate_recordset(NULL::jbpop,'[{"a":"blurfl","x":43.2},{"b":3,"c":"2012-01-20 10:42:53"}]') q;
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step2：验证填充自定义类型 jbpop 的记录集，使用已存在的记录作为目标
SELECT * FROM jsonb_populate_recordset(row('def',99,NULL)::jbpop,'[{"a":"blurfl","x":43.2},{"b":3,"c":"2012-01-20 10:42:53"}]') q;
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step3：验证填充自定义类型 jbpop 的记录集，包含复杂数据类型
SELECT * FROM jsonb_populate_recordset(NULL::jbpop,'[{"a":"blurfl","x":43.2},{"b":3,"c":"2012-01-20 10:42:53"}]') q;
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step4：验证填充自定义类型 jbpop 的记录集，使用已存在的记录作为目标，包含复杂数据类型
SELECT * FROM jsonb_populate_recordset(row('def',99,NULL)::jbpop,'[{"a":"blurfl","x":43.2},{"b":3,"c":"2012-01-20 10:42:53"}]') q;
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step5：验证填充自定义类型 jbpop 的记录集，包含复杂数据类型和数组
SELECT * FROM jsonb_populate_recordset(row('def',99,NULL)::jbpop,'[{"a":[100,200,300],"x":43.2},{"a":{"z":true},"b":3,"c":"2012-01-20 10:42:53"}]') q;
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充，包括复杂数据类型和数组
-- Step6：验证填充自定义类型 jbpop 的记录集，包含复杂数据类型和数组，字段名不匹配
SELECT * FROM jsonb_populate_recordset(row('def',99,NULL)::jbpop,'[{"c":[100,200,300],"x":43.2},{"a":{"z":true},"b":3,"c":"2012-01-20 10:42:53"}]') q;
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充，包括复杂数据类型和数组，字段名不匹配的字段被忽略
-- Step7：验证填充自定义类型 jbpop 的记录集，包含复杂数据类型
SELECT * FROM jsonb_populate_recordset(NULL::jbpop,'[{"a":"blurfl","x":43.2},{"b":3,"c":"2012-01-20 10:42:53"}]') q;
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step8：验证填充自定义类型 jbpop 的记录集，使用已存在的记录作为目标，包含复杂数据类型
SELECT * FROM jsonb_populate_recordset(row('def',99,NULL)::jbpop,'[{"a":"blurfl","x":43.2},{"b":3,"c":"2012-01-20 10:42:53"}]') q;
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充
-- Step9：验证填充自定义类型 jbpop 的记录集，包含复杂数据类型和数组
SELECT * FROM jsonb_populate_recordset(row('def',99,NULL)::jbpop,'[{"a":[100,200,300],"x":43.2},{"a":{"z":true},"b":3,"c":"2012-01-20 10:42:53"}]') q;
-- 预期结果：返回填充后的记录集，每条记录的字段被正确填充，包括复杂数据类型和数组

