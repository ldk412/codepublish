-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例102：验证jsonb的GIN路径操作类索引功能
-- Step1: 删除现有btree索引
DROP INDEX jidx;
-- 预期结果：成功删除btree索引
-- Step2: 创建GIN路径操作类索引并禁用顺序扫描
CREATE INDEX jidx ON testjsonb USING gin (j jsonb_path_ops);
SET enable_seqscan = off;
-- 预期结果：成功创建GIN路径操作类索引并禁用顺序扫描
-- Step3: 查询符合条件的记录数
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
SELECT count(*) FROM testjsonb WHERE j @> '{}';
-- 预期结果：返回符合条件的记录数
-- Step4: 恢复默认的顺序扫描设置
RESET enable_seqscan;
-- 预期结果：恢复默认设置
-- Step5: 删除GIN路径操作类索引
DROP INDEX jidx;
-- 预期结果：成功删除GIN路径操作类索引

