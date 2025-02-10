-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin 
-- 创建分区表 parted_sample，成功
create table parted_sample (a int) partition by list (a);

-- 创建分区表 parted_sample_1，成功
create table parted_sample_1 partition of parted_sample for values in (1);

-- 创建分区表 parted_sample_2，成功
create table parted_sample_2 partition of parted_sample for values in (2);

-- 使用 BERNOULLI 采样方法查询分区表 parted_sample，成功
explain (costs off)
  select * from parted_sample tablesample bernoulli (100);

-- 删除分区表及其分区，成功
drop table parted_sample, parted_sample_1, parted_sample_2;