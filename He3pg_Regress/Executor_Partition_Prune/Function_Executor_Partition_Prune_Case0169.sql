-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试嵌套分区表的查询，预期成功
create table listp (a int, b int) partition by list (a);
create table listp_1 partition of listp for values in(1) partition by list (b);
create table listp_1_1 partition of listp_1 for values in(1);
create table listp_2 partition of listp for values in(2) partition by list (b);
create table listp_2_1 partition of listp_2 for values in(2);
prepare q1 (int,int) as select * from listp where b in ($1,$2);