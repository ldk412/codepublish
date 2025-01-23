
-- @testpoint: max_parallel_workers_per_gather为4时执行含cube和windows的查询成功
-- @owner: yuchen

-- step1:设置set max_parallel_workers_per_gather=4;expect:成功
set max_parallel_workers_per_gather=4;
show max_parallel_workers_per_gather;

-- step2:建表并插入数据;expect:成功
drop table if exists t_select_0069;
create table t_select_0069 (
i_id int not null,
i_name varchar(24),
i_price numeric(5,2),
i_data varchar( 50),
i_im_id int
);
insert into t_select_0069 values ('1','sqltest_varchar_1','0.01','sqltest_varchar_1','1') ;
insert into t_select_0069 values ('2','sqltest_varchar_2','0.02','sqltest_varchar_2','2') ;
insert into t_select_0069 values ('3','sqltest_varchar_3','0.03','sqltest_varchar_3','3') ;
insert into t_select_0069 values ('4','sqltest_varchar_4','0.04','sqltest_varchar_4','4') ;
insert into t_select_0069(i_id) values ('5');

-- step3:执行含cube和windows的查询;expect:成功
select
row_number() over(order by 2)
from (select i_price as c1,'a' as c2 from t_select_0069 order by 1 desc) tb1
group by tb1.c2,cube(tb1.c1,tb1.c1)
window window1 as (order by 3)
order by 1;

-- step4:清理环境;expect:成功
drop table if exists t_select_0069;
set max_parallel_workers_per_gather=4;
