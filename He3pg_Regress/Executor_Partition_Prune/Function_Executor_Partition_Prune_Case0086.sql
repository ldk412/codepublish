-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的跨类型比较查询计划（范围分区，最大值分区），预期成功
create table rparted_by_int2_maxvalue partition of rparted_by_int2 for values from (16384) to (maxvalue);
-- 所有分区但 rparted_by_int2_maxvalue 被裁剪
explain (costs off) select * from rparted_by_int2 where a > 100000000000000;