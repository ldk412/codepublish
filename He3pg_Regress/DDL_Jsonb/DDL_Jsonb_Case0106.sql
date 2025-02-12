-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例106：验证jsonb对象字段和数组索引查询
-- 用例描述：验证jsonb对象字段和数组索引的查询行为
-- Step1：查询对象字段
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb -> 'n';
-- 预期结果：返回null
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb -> 'a';
-- 预期结果：返回1
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb -> 'b';
-- 预期结果：返回数组[1,2]
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb -> 'c';
-- 预期结果：返回对象{"1":2}
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb -> 'd';
-- 预期结果：返回对象{"1":[2,3]}
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb -> 'd' -> '1';
-- 预期结果：返回数组[2,3]
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb -> 'e';
-- 预期结果：返回null
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb -> 0;
-- 预期结果：抛出错误，因为对象不支持数字索引
-- Step2：查询数组元素
SELECT '["a","b","c",[1,2],null]'::jsonb -> 0;
-- 预期结果：返回"a"
SELECT '["a","b","c",[1,2],null]'::jsonb -> 1;
-- 预期结果：返回"b"
SELECT '["a","b","c",[1,2],null]'::jsonb -> 2;
-- 预期结果：返回"c"
SELECT '["a","b","c",[1,2],null]'::jsonb -> 3;
-- 预期结果：返回数组[1,2]
SELECT '["a","b","c",[1,2],null]'::jsonb -> 3 -> 1;
-- 预期结果：返回2
SELECT '["a","b","c",[1,2],null]'::jsonb -> 4;
-- 预期结果：返回null
SELECT '["a","b","c",[1,2],null]'::jsonb -> 5;
-- 预期结果：返回null
SELECT '["a","b","c",[1,2],null]'::jsonb -> -1;
-- 预期结果：返回null
SELECT '["a","b","c",[1,2],null]'::jsonb -> -5;
-- 预期结果：返回"a"
SELECT '["a","b","c",[1,2],null]'::jsonb -> -6;
-- 预期结果：返回null

