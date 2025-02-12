-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei

drop table if exists rp_prefix_test1;
-- 创建表并分区
create table rp_prefix_test1 (a int, b varchar) partition by range(a, b);
create table rp_prefix_test1_p1 partition of rp_prefix_test1 for values from (1, 'a') to (1, 'b');
create table rp_prefix_test1_p2 partition of rp_prefix_test1 for values from (2, 'a') to (2, 'b');

-- 查询分区修剪是否生效
explain (costs off) select * from rp_prefix_test1 where a <= 1 and b = 'a';

-- 预期结果：仅扫描 rp_prefix_test1_p1 分区

drop table rp_prefix_test1;