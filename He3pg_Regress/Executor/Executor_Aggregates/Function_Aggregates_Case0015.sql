-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 创建临时表 t1，成功
create temp table t1 (a int, b int, c int, d int, primary key (a, b));

-- 测试冗余 GROUP BY 列优化，成功
explain (costs off) select * from t1 group by a,b,c,d;

-- 测试冗余 GROUP BY 列优化，成功
explain (costs off) select a,c from t1 group by a,c,d;

-- 创建临时表 t2，成功
create temp table t2 (x int, y int, z int, primary key (x, y));

-- 测试冗余 GROUP BY 列优化，成功
explain (costs off) select *
from t1 inner join t2 on t1.a = t2.x and t1.b = t2.y
group by t1.a,t1.b,t1.c,t1.d,t2.x,t2.y,t2.z;

-- 测试冗余 GROUP BY 列优化，成功
explain (costs off) select t1.*,t2.x,t2.z
from t1 inner join t2 on t1.a = t2.x and t1.b = t2.y
group by t1.a,t1.b,t1.c,t1.d,t2.x,t2.z;

-- 创建临时表 t3，成功
create temp table t3 (a int, b int, c int, primary key(a, b) deferrable);

-- 测试冗余 GROUP BY 列优化，成功
explain (costs off) select * from t3 group by a,b,c;

-- 创建临时表 t1c，成功
create temp table t1c () inherits (t1);

-- 测试冗余 GROUP BY 列优化，成功
explain (costs off) select * from t1 group by a,b,c,d;

-- 测试冗余 GROUP BY 列优化，成功
explain (costs off) select * from only t1 group by a,b,c,d;

-- 创建分区表 p_t1，成功
create temp table p_t1 (
  a int,
  b int,
  c int,
  d int,
  primary key(a,b)
) partition by list(a);

create temp table p_t1_1 partition of p_t1 for values in(1);
create temp table p_t1_2 partition of p_t1 for values in(2);

-- 测试冗余 GROUP BY 列优化，成功
explain (costs off) select * from p_t1 group by a,b,c,d;

drop table t1 cascade;
drop table t2;
drop table t3;
drop table p_t1;