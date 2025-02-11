-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin
-- 创建分区表 p_t1，成功
DROP TABLE IF EXISTS p_t1;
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


drop table p_t1;