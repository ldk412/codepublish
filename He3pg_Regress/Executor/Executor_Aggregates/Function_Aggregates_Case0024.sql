-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 开始事务，成功
begin work;

-- 创建自定义聚合函数状态类型 avg_state，成功
create type avg_state as (total bigint, count bigint);

-- 创建自定义聚合函数的转换函数 avg_transfn，成功
create or replace function avg_transfn(state avg_state, n int) returns avg_state as
$$
declare new_state avg_state;
begin
	raise notice 'avg_transfn called with %', n;
	if state is null then
		if n is not null then
			new_state.total := n;
			new_state.count := 1;
			return new_state;
		end if;
		return null;
	elsif n is not null then
		state.total := state.total + n;
		state.count := state.count + 1;
		return state;
	end if;

	return null;
end
$$ language plpgsql;

-- 创建自定义聚合函数的最终函数 avg_finalfn，成功
create function avg_finalfn(state avg_state) returns int4 as
$$
begin
	if state is null then
		return NULL;
	else
		return state.total / state.count;
	end if;
end
$$ language plpgsql;

-- 创建自定义聚合函数的最终函数 sum_finalfn，成功
create function sum_finalfn(state avg_state) returns int4 as
$$
begin
	if state is null then
		return NULL;
	else
		return state.total;
	end if;
end
$$ language plpgsql;

-- 创建自定义聚合函数 my_avg，成功
create aggregate my_avg(int4)
(
   stype = avg_state,
   sfunc = avg_transfn,
   finalfunc = avg_finalfn
);

-- 创建自定义聚合函数 my_sum，成功
create aggregate my_sum(int4)
(
   stype = avg_state,
   sfunc = avg_transfn,
   finalfunc = sum_finalfn
);

-- 测试聚合函数状态共享，成功
select my_avg(one),my_avg(one) from (values(1),(3)) t(one);

-- 测试聚合函数状态共享，成功
select my_avg(one),my_sum(one) from (values(1),(3)) t(one);

-- 测试聚合函数状态共享，成功
select my_avg(distinct one),my_sum(distinct one) from (values(1),(3),(1)) t(one);

-- 测试聚合函数状态共享，预期失败（DISTINCT 不匹配）
select my_avg(distinct one),my_sum(one) from (values(1),(3)) t(one);

-- 测试聚合函数状态共享，预期失败（FILTER 不匹配）
select my_avg(one) filter (where one > 1),my_sum(one) from (values(1),(3)) t(one);

-- 测试聚合函数状态共享，预期失败（输入列不匹配）
select my_avg(one),my_sum(two) from (values(1,2),(3,4)) t(one,two);

-- 测试有序集合聚合函数状态共享，成功
select
  percentile_cont(0.5) within group (order by a),
  percentile_disc(0.5) within group (order by a)
from (values(1::float8),(3),(5),(7)) t(a);

-- 测试有序集合聚合函数状态共享，成功
select
  percentile_cont(0.25) within group (order by a),
  percentile_disc(0.5) within group (order by a)
from (values(1::float8),(3),(5),(7)) t(a);

-- 测试有序集合聚合函数状态共享，预期失败（函数不匹配）
select
  rank(4) within group (order by a),
  dense_rank(4) within group (order by a)
from (values(1),(3),(5),(7)) t(a);

-- 创建自定义聚合函数 my_sum_init，成功
create aggregate my_sum_init(int4)
(
   stype = avg_state,
   sfunc = avg_transfn,
   finalfunc = sum_finalfn,
   initcond = '(10,0)'
);

-- 创建自定义聚合函数 my_avg_init，成功
create aggregate my_avg_init(int4)
(
   stype = avg_state,
   sfunc = avg_transfn,
   finalfunc = avg_finalfn,
   initcond = '(10,0)'
);

-- 创建自定义聚合函数 my_avg_init2，成功
create aggregate my_avg_init2(int4)
(
   stype = avg_state,
   sfunc = avg_transfn,
   finalfunc = avg_finalfn,
   initcond = '(4,0)'
);

-- 测试聚合函数状态共享，成功
select my_sum_init(one),my_avg_init(one) from (values(1),(3)) t(one);

-- 测试聚合函数状态共享，预期失败（INITCOND 不匹配）
select my_sum_init(one),my_avg_init2(one) from (values(1),(3)) t(one);

-- 回滚事务，成功
rollback;