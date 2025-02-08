-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 测试 FILTER 子句，成功
select min(unique1) filter (where unique1 > 100) from tenk1;

-- 测试 FILTER 子句，成功
select sum(1/ten) filter (where ten > 0) from tenk1;

-- 测试 FILTER 子句，成功
select ten, sum(distinct four) filter (where four::text ~ '123') from onek a
group by ten;

-- 测试 FILTER 子句，成功
select ten, sum(distinct four) filter (where four > 10) from onek a
group by ten
having exists (select 1 from onek b where sum(distinct a.four) = b.four);

-- 测试 FILTER 子句，成功
select max(foo COLLATE "C") filter (where (bar collate "POSIX") > '0')
from (values ('a', 'b')) AS v(foo,bar);

-- 测试 FILTER 子句，成功
select (select count(*)
        from (values (1)) t0(inner_c))
from (values (2),(3)) t1(outer_c);

-- 测试 FILTER 子句，成功
select (select count(*) filter (where outer_c <> 0)
        from (values (1)) t0(inner_c))
from (values (2),(3)) t1(outer_c);

-- 测试 FILTER 子句，成功
select (select count(inner_c) filter (where outer_c <> 0)
        from (values (1)) t0(inner_c))
from (values (2),(3)) t1(outer_c);

-- 测试 FILTER 子句，成功
select
  (select max((select i.unique2 from tenk1 i where i.unique1 = o.unique1))
     filter (where o.unique1 < 10))
from tenk1 o;

-- 测试 FILTER 子句，成功
select sum(unique1) FILTER (WHERE
  unique1 IN (SELECT unique1 FROM onek where unique1 < 100)) FROM tenk1;

-- 测试 FILTER 子句，成功
select aggfns(distinct a,b,c order by a,c using ~<~,b) filter (where a > 1)
    from (values (1,3,'foo'),(0,null,null),(2,2,'bar'),(3,1,'baz')) v(a,b,c),
    generate_series(1,2) i;