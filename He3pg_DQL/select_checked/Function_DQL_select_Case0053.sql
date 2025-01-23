
-- @testpoint: 两个bool类型进行union，执行成功
-- @owner: yuchen

--step01:创建表;expect:成功
drop table if exists t_dml_select_0002_1;
create table t_dml_select_0002_1 (
  i_id int4 not null, 
  i_name varchar(24), 
  i_price numeric(5, 2), 
  i_data varchar(50), 
  i_im_id int4, 
  constraint dml_select_pkey primary key (i_id)
);

drop table if exists t_dml_select_0002_2;
create table t_dml_select_0002_2 (
  no_w_id int4 not null, no_d_id int4 not null, 
  no_o_id int4 not null
);

--step02:插入数据;expect:成功
insert into t_dml_select_0002_1 values ('1','sqltest_varchar_1','0.01','sqltest_varchar_1','1');
insert into t_dml_select_0002_1 values ('2','sqltest_varchar_2','0.02','sqltest_varchar_2','2');
insert into t_dml_select_0002_1 values ('3','sqltest_varchar_3','0.03','sqltest_varchar_3','3');
insert into t_dml_select_0002_1 values ('4','sqltest_varchar_4','0.04','sqltest_varchar_4','4');
insert into t_dml_select_0002_1 values ('5');
insert into t_dml_select_0002_2 values('1','1','1');
insert into t_dml_select_0002_2 values('2','2','2');
insert into t_dml_select_0002_2 values('3','3','3');
insert into t_dml_select_0002_2 values('4','4','4');
insert into t_dml_select_0002_2 values('5','5','5');

--step03:两个bool类型进行union查询sql;expect:成功
select 
  avg(alias24.alias17)> 2 as alias32 
from 
  t_dml_select_0002_1, 
  (
    select 
      alias12.alias5 as alias17 
    from 
      (
        select 
          sin(t_dml_select_0002_2.no_o_id) alias5 
        from 
          t_dml_select_0002_2
      ) alias12
  ) alias24 
group by 
  t_dml_select_0002_1.i_im_id 
having 
  1 > 2 
union 
select 
  true 
from 
  t_dml_select_0002_1;

--step04:清理环境;expect:成功
drop table t_dml_select_0002_1, t_dml_select_0002_2 cascade;
