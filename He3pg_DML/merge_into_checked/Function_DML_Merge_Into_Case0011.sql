

-- @testpoint: 进行merge into操作
-- @owner: yuchen
--step1: 创建目标表和源表并插入数据; expect: 成功
drop table if exists t_mergeinto_17_01;
drop table if exists t_mergeinto_17_02;
create table t_mergeinto_17_01(product_id integer,product_name varchar(60),
category varchar(60));
insert into t_mergeinto_17_01 values (1501, 'vivitar 35mm', 'electrncs');
insert into t_mergeinto_17_01 values (1502, 'olympus is50', 'electrncs');
insert into t_mergeinto_17_01 values (1600, 'play gym', 'toys');
insert into t_mergeinto_17_01 values (1601, 'lamaze', 'toys');
insert into t_mergeinto_17_01 values (1666, 'harry potter', 'dvd');
create table t_mergeinto_17_02(product_id integer,product_name varchar(60),
category varchar(60));
insert into t_mergeinto_17_02 values (1502, 'olympus camera', 'electrncs');
insert into t_mergeinto_17_02 values (1601, 'lamaze', 'toys');
insert into t_mergeinto_17_02 values (1666, 'harry potter', 'toys');
insert into t_mergeinto_17_02 values (1700, 'wait interface', 'books');
--step2: 查询目标表数据; expect:成功
select * from t_mergeinto_17_01;
--step3: 删除表目标表; expect:表删除成功
drop table t_mergeinto_17_01 cascade;
drop table t_mergeinto_17_02;
