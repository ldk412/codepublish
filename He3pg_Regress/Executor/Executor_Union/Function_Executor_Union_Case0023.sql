-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang

-- 创建表，预期成功
drop table if exists tenk1;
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

-- 检查INTERSECT 和 EXCEPT 的哈希（hashed）和排序（sorted）两种实现方式，预期成功
set enable_hashagg to on;

explain (costs off)
select count(*) from
    ( select unique1 from tenk1 intersect select fivethous from tenk1 ) ss;
select count(*) from
    ( select unique1 from tenk1 intersect select fivethous from tenk1 ) ss;

explain (costs off)
select unique1 from tenk1 except select unique2 from tenk1 where unique2 != 10;
select unique1 from tenk1 except select unique2 from tenk1 where unique2 != 10;

set enable_hashagg to off;

explain (costs off)
select count(*) from
    ( select unique1 from tenk1 intersect select fivethous from tenk1 ) ss;
select count(*) from
    ( select unique1 from tenk1 intersect select fivethous from tenk1 ) ss;

explain (costs off)
select unique1 from tenk1 except select unique2 from tenk1 where unique2 != 10;
select unique1 from tenk1 except select unique2 from tenk1 where unique2 != 10;

reset enable_hashagg;
