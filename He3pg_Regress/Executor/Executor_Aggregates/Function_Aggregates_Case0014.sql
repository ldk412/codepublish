-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin
-- 创建表tenk1
DROP TABLE IF EXISTS tenk1;
CREATE TABLE tenk1 (
                       unique1		int4,
                       unique2		int4,
                       two			int4,
                       four		int4,
                       ten			int4,
                       twenty		int4,
                       hundred		int4,
                       thousand	int4,
                       twothousand	int4,
                       fivethous	int4,
                       tenthous	int4,
                       odd			int4,
                       even		int4,
                       stringu1	name,
                       stringu2	name,
                       string4		name
);

-- 创建表int4_tbl
DROP TABLE IF EXISTS INT4_TBL;
CREATE TABLE INT4_TBL(f1 int4);
INSERT INTO INT4_TBL(f1) VALUES ('   0  ');
INSERT INTO INT4_TBL(f1) VALUES ('123456     ');
INSERT INTO INT4_TBL(f1) VALUES ('    -123456');
-- 测试优化聚合函数，成功
explain (costs off)
  select min(unique1) from tenk1;
select min(unique1) from tenk1;

-- 测试优化聚合函数，成功
explain (costs off)
  select max(unique1) from tenk1;
select max(unique1) from tenk1;

-- 测试优化聚合函数，成功
explain (costs off)
  select max(unique1) from tenk1 where unique1 < 42;
select max(unique1) from tenk1 where unique1 < 42;

-- 测试优化聚合函数，成功
explain (costs off)
  select max(unique1) from tenk1 where unique1 > 42;
select max(unique1) from tenk1 where unique1 > 42;

-- 测试优化聚合函数，成功
begin;
set local max_parallel_workers_per_gather = 0;
explain (costs off)
  select max(unique1) from tenk1 where unique1 > 42000;
select max(unique1) from tenk1 where unique1 > 42000;
rollback;

-- 测试优化聚合函数，成功
explain (costs off)
  select max(tenthous) from tenk1 where thousand = 33;
select max(tenthous) from tenk1 where thousand = 33;

-- 测试优化聚合函数，成功
explain (costs off)
  select min(tenthous) from tenk1 where thousand = 33;
select min(tenthous) from tenk1 where thousand = 33;

-- 测试优化聚合函数，成功
explain (costs off)
  select f1, (select min(unique1) from tenk1 where unique1 > f1) AS gt
    from int4_tbl;
select f1, (select min(unique1) from tenk1 where unique1 > f1) AS gt
  from int4_tbl;

-- 测试优化聚合函数，成功
explain (costs off)
  select distinct max(unique2) from tenk1;
select distinct max(unique2) from tenk1;

-- 测试优化聚合函数，成功
explain (costs off)
  select max(unique2) from tenk1 order by 1;
select max(unique2) from tenk1 order by 1;

-- 测试优化聚合函数，成功
explain (costs off)
  select max(unique2) from tenk1 order by max(unique2);
select max(unique2) from tenk1 order by max(unique2);

-- 测试优化聚合函数，成功
explain (costs off)
  select max(unique2) from tenk1 order by max(unique2)+1;
select max(unique2) from tenk1 order by max(unique2)+1;

-- 测试优化聚合函数，成功
explain (costs off)
  select max(unique2), generate_series(1,3) as g from tenk1 order by g desc;
select max(unique2), generate_series(1,3) as g from tenk1 order by g desc;

-- 测试优化聚合函数，成功
explain (costs off)
  select max(100) from tenk1;
select max(100) from tenk1;

-- 测试优化聚合函数，成功
create table minmaxtest(f1 int);
create table minmaxtest1() inherits (minmaxtest);
create table minmaxtest2() inherits (minmaxtest);
create table minmaxtest3() inherits (minmaxtest);
create index minmaxtesti on minmaxtest(f1);
create index minmaxtest1i on minmaxtest1(f1);
create index minmaxtest2i on minmaxtest2(f1 desc);
create index minmaxtest3i on minmaxtest3(f1) where f1 is not null;

insert into minmaxtest values(11), (12);
insert into minmaxtest1 values(13), (14);
insert into minmaxtest2 values(15), (16);
insert into minmaxtest3 values(17), (18);

explain (costs off)
  select min(f1), max(f1) from minmaxtest;
select min(f1), max(f1) from minmaxtest;

-- 测试优化聚合函数，成功
explain (costs off)
  select distinct min(f1), max(f1) from minmaxtest;
select distinct min(f1), max(f1) from minmaxtest;

drop table minmaxtest cascade;