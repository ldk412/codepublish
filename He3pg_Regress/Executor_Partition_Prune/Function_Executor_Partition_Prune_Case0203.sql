-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
drop table if exists pp_enumpart;
drop type if exists pp_colors;
-- 创建枚举类型和表
create type pp_colors as enum ('green', 'blue', 'black');
create table pp_enumpart (a pp_colors) partition by list (a);
create table pp_enumpart_green partition of pp_enumpart for values in ('green');
create table pp_enumpart_blue partition of pp_enumpart for values in ('blue');

-- 查询分区修剪是否生效
explain (costs off) select * from pp_enumpart where a = 'blue';

-- 预期结果：仅扫描 pp_enumpart_blue 分区

drop table pp_enumpart;
drop type pp_colors;