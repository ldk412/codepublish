-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例105：验证jsonb嵌套结构的索引查询
-- 用例描述：验证jsonb嵌套结构的索引查询是否正确，包括顺序扫描和位图扫描
-- Step1：创建临时表并插入测试数据
create temp table nestjsonb (j jsonb);
insert into nestjsonb (j) values ('{"a":[["b",{"x":1}],["b",{"x":2}]],"c":3}');
insert into nestjsonb (j) values ('[[14,2,3]]');
insert into nestjsonb (j) values ('[1,[14,2,3]]');
-- Step2：创建GIN索引
create index on nestjsonb using gin(j jsonb_path_ops);
-- Step3：启用顺序扫描，禁用位图扫描，测试嵌套包含查询
set enable_seqscan = on;
set enable_bitmapscan = off;
select * from nestjsonb where j @> '{"a":[[{"x":2}]]}'::jsonb;
-- 预期结果：返回包含嵌套结构满足条件的记录
select * from nestjsonb where j @> '{"c":3}';
-- 预期结果：返回包含字段"c"值为3的记录
select * from nestjsonb where j @> '[[14]]';
-- 预期结果：返回包含数组元素[14]的记录
-- Step4：禁用顺序扫描，启用位图扫描，测试嵌套包含查询
set enable_seqscan = off;
set enable_bitmapscan = on;
select * from nestjsonb where j @> '{"a":[[{"x":2}]]}'::jsonb;
-- 预期结果：返回包含嵌套结构满足条件的记录
select * from nestjsonb where j @> '{"c":3}';
-- 预期结果：返回包含字段"c"值为3的记录
select * from nestjsonb where j @> '[[14]]';
-- 预期结果：返回包含数组元素[14]的记录
-- Step5：重置扫描方式设置
reset enable_seqscan;
reset enable_bitmapscan;

