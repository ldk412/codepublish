-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 创建表并分区
create table pp_intrangepart (a int4range) partition by list (a);
create table pp_intrangepart12 partition of pp_intrangepart for values in ('[1,2]');
create table pp_intrangepart2inf partition of pp_intrangepart for values in ('[2,)');

-- 查询分区修剪是否生效
explain (costs off) select * from pp_intrangepart where a = '[1,2]'::int4range;

-- 预期结果：仅扫描 pp_intrangepart12 分区