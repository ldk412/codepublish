-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 创建表并继承
create table inh_lp (a int, value int);
create table inh_lp1 (a int, value int, check(a = 1)) inherits (inh_lp);
create table inh_lp2 (a int, value int, check(a = 2)) inherits (inh_lp);

-- 查询分区修剪是否生效
explain (costs off) select * from inh_lp where a = 1;

-- 预期结果：扫描所有继承表