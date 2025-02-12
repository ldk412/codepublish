-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试反向追加扫描，预期成功
create table list_part (a int) partition by list (a);
create table list_part1 partition of list_part for values in (1);
create table list_part2 partition of list_part for values in (2);
create table list_part3 partition of list_part for values in (3);
create table list_part4 partition of list_part for values in (4);
insert into list_part select generate_series(1,4);
begin;
-- 不要从表中选择实际值，因为追加的子节点顺序可能不稳定。
declare cur SCROLL CURSOR for select 1 from list_part where a > (select 1) and a < (select 4);
-- 超过最终行
move 3 from cur;
-- 确保我们得到两行。
fetch backward all from cur;
commit;