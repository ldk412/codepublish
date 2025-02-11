-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 创建记录类型和表
create type pp_rectype as (a int, b int);
create table pp_recpart (a pp_rectype) partition by list (a);
create table pp_recpart_11 partition of pp_recpart for values in ('(1,1)');
create table pp_recpart_23 partition of pp_recpart for values in ('(2,3)');

-- 查询分区修剪是否生效
explain (costs off) select * from pp_recpart where a = '(1,1)'::pp_rectype;

-- 预期结果：仅扫描 pp_recpart_11 分区