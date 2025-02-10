-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例22：验证JSONB的each函数
-- 用例描述：验证JSONB的each函数，提取对象中的键值对
-- Step1：验证简单对象的键值对
SELECT jsonb_each('{"f1":[1,2,3],"f2":{"f3":1},"f4":null}'); -- 预期结果：返回键值对
-- Step2：验证复杂对象的键值对
SELECT jsonb_each('{"a":{"b":"c","c":"b","1":"first"},"b":[1,2],"c":"cc","1":"first","n":null}'::jsonb) AS q; -- 预期结果：返回键值对
-- Step3：验证each函数的表格式输出
SELECT * FROM jsonb_each('{"f1":[1,2,3],"f2":{"f3":1},"f4":null,"f5":99,"f6":"stringy"}') q; -- 预期结果：返回键值对
SELECT * FROM jsonb_each('{"a":{"b":"c","c":"b","1":"first"},"b":[1,2],"c":"cc","1":"first","n":null}'::jsonb) AS q; -- 预期结果：返回键值对

