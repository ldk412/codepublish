-- @testpoint: Regress, Function, Temp
-- @owner: zhangtao 
-- 用例描述：测试分区临时表的依赖关系
-- 开始事务，成功
begin;

-- 创建分区临时表，成功
create temp table temp_parted_oncommit_test (a int)
  partition by list (a) on commit drop;

-- 创建分区，成功
create temp table temp_parted_oncommit_test1
  partition of temp_parted_oncommit_test
  for values in (1) on commit delete rows;

-- 创建分区，成功
create temp table temp_parted_oncommit_test2
  partition of temp_parted_oncommit_test
  for values in (2) on commit drop;

-- 向分区表插入数据，成功
insert into temp_parted_oncommit_test values (1), (2);

-- 提交事务，成功
commit;

-- 查询分区表数据，失败（注：表已被删除）
-- select * from temp_parted_oncommit_test;

-- 查询系统表中的分区表信息，成功
select relname from pg_class where relname ~ '^temp_parted_oncommit_test';