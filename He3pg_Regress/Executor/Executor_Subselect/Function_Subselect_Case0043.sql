-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试 IN 使用 UniquePath 时的唯一性语义，成功
create temp table numeric_table (num_col numeric);
insert into numeric_table values (1), (1.000000000000000000001), (2), (3);

create temp table float_table (float_col float8);
insert into float_table values (1), (2), (3);

select * from float_table
  where float_col in (select num_col from numeric_table);

select * from numeric_table
  where num_col in (select float_col from float_table);