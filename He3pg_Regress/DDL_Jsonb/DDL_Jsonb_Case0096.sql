-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例96：验证jsonb的索引功能
-- Step1: 查询符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":null}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":"CC"}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":"CC", "public":true}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"age":25}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"age":25.0}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ? 'public';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ? 'bar';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ?| ARRAY['public','disabled'];
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ?& ARRAY['public','disabled'];
-- 预期结果：返回符合条件的记录数
-- Step2: 创建GIN索引并禁用顺序扫描
CREATE INDEX jidx ON testjsonb USING gin (j);
SET enable_seqscan = off;
-- 预期结果：成功创建GIN索引并禁用顺序扫描
-- Step3: 使用GIN索引查询符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":null}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":"CC"}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"wait":"CC", "public":true}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"age":25}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"age":25.0}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"array":["foo"]}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{"array":["bar"]}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j @> '{}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ? 'public';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ? 'bar';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ?| ARRAY['public','disabled'];
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j ?& ARRAY['public','disabled'];
-- 预期结果：返回符合条件的记录数

