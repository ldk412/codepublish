-- @owner: zhangshuai3
-- @testpoint:视图查询使用ORDER BY 排序前后，结果一致
--step1:创建测试表，expect:成功
create table t1
(
    c1 int,
    c2 text
);
create table t2
(
    c1 int,
    c2 text
);
--step2:插入测试数据，expet:成功
insert into t1
values (generate_series(1, 10), 'hello');
insert into t2
values (generate_series(1, 10), 'world');
--step3:创建索引，expect:成功
create index idx_t2_c1 on t2 (c1);
--step4:创建视图，expect:成功
create view v_index_nestloop as
select t1.c1 cc1, t1.c2 cc2, case when t1.c1 = 1 then 1 when t1.c1 = 2 then 2 else t2.c1 end cc3, t2.c2 cc4
from t1
         left join t2 on t1.c1 = t2.c1;
--step5:设置参数，expect:成功
set enable_mergejoin to off;
set enable_hashjoin to off;
set enable_seqscan to off;
--step5:查询视图，expect:查询结果一致
select *
from v_index_nestloop
where cc3 = 2
order by cc3;
select *
from v_index_nestloop
where cc3 = 2;
--step6:清理环境；expect：清理成功
drop table t1 cascade;
drop table t2 cascade;