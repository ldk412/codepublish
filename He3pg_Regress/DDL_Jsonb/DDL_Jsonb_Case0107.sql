-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例107：验证jsonb字段存在性检查
-- 用例描述：验证jsonb字段存在性检查的行为
-- Step1：检查字段是否存在
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb ? 'n';
-- 预期结果：返回True
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb ? 'a';
-- 预期结果：返回True
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb ? 'b';
-- 预期结果：返回True
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb ? 'c';
-- 预期结果：返回True
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb ? 'd';
-- 预期结果：返回True
SELECT '{"n":null,"a":1,"b":[1,2],"c":{"1":2},"d":{"1":[2,3]}}'::jsonb ? 'e';
-- 预期结果：返回False

