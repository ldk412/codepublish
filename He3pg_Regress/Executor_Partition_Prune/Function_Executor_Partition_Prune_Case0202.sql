-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
drop table if exists pph_arrpart;
-- 创建表并分区
create table pph_arrpart (a int[]) partition by hash (a);
create table pph_arrpart1 partition of pph_arrpart for values with (modulus 2, remainder 0);
create table pph_arrpart2 partition of pph_arrpart for values with (modulus 2, remainder 1);

-- 插入数据
insert into pph_arrpart values ('{1}'), ('{1, 2}'), ('{4, 5}');

-- 查询分区修剪是否生效
explain (costs off) select * from pph_arrpart where a = '{1}';

-- 预期结果：仅扫描 pph_arrpart2 分区

drop table pph_arrpart;