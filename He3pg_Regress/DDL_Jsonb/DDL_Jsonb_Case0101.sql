-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例101：验证jsonb的btree索引功能
-- Step1: 删除现有索引
DROP INDEX jidx;
DROP INDEX jidx_array;
-- 预期结果：成功删除现有索引
-- Step2: 创建btree索引并禁用顺序扫描
CREATE INDEX jidx ON testjsonb USING btree (j);
SET enable_seqscan = off;
-- 预期结果：成功创建btree索引并禁用顺序扫描
-- Step3: 查询符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j > '{"p":1}';
-- 预期结果：返回符合条件的记录数
SELECT count(*) FROM testjsonb WHERE j = '{"pos":98, "line":371, "node":"CBA", "indexed":true}';
-- 预期结果：返回符合条件的记录数

