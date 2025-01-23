
-- @testpoint: 设置query_dop=4时，执行intersect查询成功
-- @owner: yuchen

-- step1:建表并插入数据;expect:成功
drop table if exists t_select_0068_01;
drop table if exists t_select_0068_02;
create table t_select_0068_01 (
i_id int not null,
i_name varchar(24),
i_price numeric(5,2),
i_data varchar( 50),
i_im_id int
);
insert into t_select_0068_01 values ('1','sqltest_varchar_1','0.01','sqltest_varchar_1','1') ;
insert into t_select_0068_01 values ('2','sqltest_varchar_2','0.02','sqltest_varchar_2','2') ;
insert into t_select_0068_01 values ('3','sqltest_varchar_3','0.03','sqltest_varchar_3','3') ;
insert into t_select_0068_01 values ('4','sqltest_varchar_4','0.04','sqltest_varchar_4','4') ;
insert into t_select_0068_01(i_id) values ('5');

create table t_select_0068_02(
w_id int not null,
w_ytd numeric(12,2),
w_tax numeric(4,4),
w_name varchar(10),
w_street_1 varchar(20),
w_street_2 varchar(20),
w_city varchar(20),
w_state char(2),
w_zip char(9)
);
insert into t_select_0068_02 values('1','0.01','0.0001','sqltest_va','sqltest_varchar_1','sqltest_varchar_1','sqltest_varchar_1','sq','sqltest_b');
insert into t_select_0068_02 values('2','0.02','0.0002','sqltest_va','sqltest_varchar_2','sqltest_varchar_2','sqltest_varchar_2','sq','sqltest_b');
insert into t_select_0068_02 values('3','0.03','0.0003','sqltest_va','sqltest_varchar_3','sqltest_varchar_3','sqltest_varchar_3','sq','sqltest_b');
insert into t_select_0068_02 values('4','0.04','0.0004','sqltest_va','sqltest_varchar_4','sqltest_varchar_4','sqltest_varchar_4','sq','sqltest_b');
insert into t_select_0068_02(w_id) values('5');

-- step2:设置set max_parallel_workers_per_gather =4;expect:成功
set max_parallel_workers_per_gather =4;
show max_parallel_workers_per_gather ;

-- step3:执行查询;expect:成功
select 0.01
from t_select_0068_01
intersect
select first_value(i_price) over (order by 2)
from t_select_0068_01
where i_id <=(select w_id from t_select_0068_02
where t_select_0068_01.i_name not like 'sqltest_varchar_2' order by 1 limit 1)
group by i_price;

-- step4:清理环境;expect:成功
drop table if exists t_select_0068_01;
drop table if exists t_select_0068_02;
set max_parallel_workers_per_gather =1;
