-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
drop table if exists pp_arrpart;
-- 创建表并分区
create table pp_arrpart (a int[]) partition by list (a);
create table pp_arrpart1 partition of pp_arrpart for values in ('{1}');
create table pp_arrpart2 partition of pp_arrpart for values in ('{2, 3}', '{4, 5}');

-- 查询分区修剪是否生效
explain (costs off) select * from pp_arrpart where a = '{1}';

-- 预期结果：仅扫描 pp_arrpart1 分区