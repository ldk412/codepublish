-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例32: 测试视图的创建和查询
-- Step1: 创建基础表
drop table if exists at_base_table;
create table at_base_table(id int, stuff text);
insert into at_base_table values (23, 'skidoo');
-- 预期结果：成功

-- Step2: 创建视图
create view at_view_1 as select * from at_base_table bt;
create view at_view_2 as select *, to_json(v1) as j from at_view_1 v1;
-- 预期结果：成功

-- Step3: 查询视图结构和数据
\d+ at_view_1
\d+ at_view_2
explain (verbose, costs off) select * from at_view_2;
select * from at_view_2;
-- 预期结果：成功

-- Step4: 替换视图并查询
create or replace view at_view_1 as select *, 2+2 as more from at_base_table bt;
\d+ at_view_1
\d+ at_view_2
explain (verbose, costs off) select * from at_view_2;
select * from at_view_2;
-- 预期结果：成功

-- Step5: 清理测试环境
drop view at_view_2;
drop view at_view_1;
drop table at_base_table;
-- 预期结果：成功


