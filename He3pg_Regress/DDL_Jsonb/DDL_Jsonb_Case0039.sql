-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例39：验证 jsonb_build_object 和 jsonb_object_agg 函数在实际数据中的使用
-- 用例描述：验证 jsonb_build_object 和 jsonb_object_agg 函数是否可以正确处理实际数据
-- Step1：创建临时表并插入数据
CREATE TEMP TABLE foo (serial_num int, name text, type text);
INSERT INTO foo VALUES (847001,'t15','GE1043');
INSERT INTO foo VALUES (847002,'t16','GE1043');
INSERT INTO foo VALUES (847003,'sub-alpha','GESS90');
-- Step2：验证 jsonb_build_object 和 jsonb_object_agg 的组合使用
SELECT jsonb_build_object('turbines',jsonb_object_agg(serial_num,jsonb_build_object('name',name,'type',type)))
FROM foo;
-- 预期结果：返回一个 JSONB 对象，包含聚合后的数据

