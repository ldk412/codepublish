-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试使用稳定函数的运行时分区裁剪，预期成功
create function list_part_fn(int) returns int as $$ begin return $1; end;$$ language plpgsql stable;/
-- 确保使用不包含变量的稳定函数进行裁剪
explain (analyze, costs off, summary off, timing off) select * from list_part where a = list_part_fn(1);