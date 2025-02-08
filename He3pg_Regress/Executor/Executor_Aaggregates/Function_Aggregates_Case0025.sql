-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 开始事务，成功
begin work;

-- 创建自定义聚合函数的转换函数 sum_transfn，成功
create or replace function sum_transfn(state int4, n int4) returns int4 as
$$
declare new_state int4;
begin
	raise notice 'sum_transfn called with %', n;
	if state is null then
		if n is not null then
			new_state := n;
			return new_state;
		end if;
		return null;
	elsif n is not null then
		state := state + n;
		return state;
	end if;

	return null;
end
$$ language plpgsql;

-- 创建自定义聚合函数的最终函数 halfsum_finalfn，成功
create function halfsum_finalfn(state int4) returns int4 as
$$
begin
	if state is null then
		return NULL;
	else
		return state / 2;
	end if;
end
$$ language plpgsql;

-- 创建自定义聚合函数 my_sum，成功
create aggregate my_sum(int4)
(
   stype = int4,
   sfunc = sum_transfn
);

-- 创建自定义聚合函数 my_half_sum，成功
create aggregate my_half_sum(int4)
(
   stype = int4,
   sfunc = sum_transfn,
   finalfunc = halfsum_finalfn
);

-- 测试聚合函数状态共享，成功
select my_sum(one),my_half_sum(one) from (values(1),(2),(3),(4)) t(one);

-- 回滚事务，成功
rollback;