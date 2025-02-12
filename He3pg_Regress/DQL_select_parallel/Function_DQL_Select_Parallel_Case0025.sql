-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 测试在 Gather Merge（聚集合并）中，目标列表中的表达式是否被下推。
create function sp_simple_func(var1 integer) returns integer
as $$
begin
        return var1 + 10;
end;
$$ language plpgsql PARALLEL SAFE;

-- 解释查询计划
explain (costs off, verbose)
    select ten, sp_simple_func(ten) from tenk1 where ten < 100 order by ten;

-- 执行查询并返回结果
select ten, sp_simple_func(ten) from tenk1 where ten < 100 order by ten;

-- 删除测试函数
drop function sp_simple_func(integer);