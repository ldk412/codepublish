-- @testpoint: Regress, Function, Temp
-- @owner: zhangtao 
-- 用例描述：测试分区临时表的ON COMMIT行为
-- 开始事务，成功
begin;

-- 创建分区临时表，成功
create temp table temp_parted_oncommit (a int)
  partition by list (a) on commit delete rows;

-- 创建分区，成功
create temp table temp_parted_oncommit_1
  partition of temp_parted_oncommit
  for values in (1) on commit delete rows;

-- 向分区表插入数据，成功
insert into temp_parted_oncommit values (1);

-- 提交事务，成功
commit;

-- 查询分区表数据，成功（注：数据已被删除）
select * from temp_parted_oncommit;

-- 删除分区表，成功
drop table temp_parted_oncommit;