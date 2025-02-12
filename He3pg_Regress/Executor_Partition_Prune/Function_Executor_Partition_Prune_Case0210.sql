-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei

-- 创建表并分区
create table listp (a int, b int) partition by list (a);
create table listp1 partition of listp for values in(1);
create table listp2 partition of listp for values in(2) partition by list(b);
create table listp2_10 partition of listp2 for values in (10);

-- 查询分区修剪是否生效
explain (analyze, costs off, summary off, timing off)
select * from listp where a = (select 2) and b <> 10;

-- 预期结果：仅扫描相关分区