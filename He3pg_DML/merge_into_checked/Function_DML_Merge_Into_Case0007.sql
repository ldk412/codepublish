-- @testpoint: 目标表和源表都存在进行merge into操作
--step1:创建目标表，源表并插入数据; expect:成功
drop table if exists t_mergeinto_07_01;
drop table if exists t_mergeinto_07_02;
create table t_mergeinto_07_01
(
    product_id   integer,
    product_name varchar(60),
    category     varchar(60)
);
insert into t_mergeinto_07_01
values (1501, 'vivitar 35mm', 'electrncs');
insert into t_mergeinto_07_01
values (1502, 'olympus is50', 'electrncs');
insert into t_mergeinto_07_01
values (1600, 'play gym', 'toys');
insert into t_mergeinto_07_01
values (1601, 'lamaze', 'toys');
insert into t_mergeinto_07_01
values (1666, 'harry potter', 'dvd');
select *
from t_mergeinto_07_01
order by product_id;
create table t_mergeinto_07_02
(
    product_id   integer,
    product_name varchar(60),
    category     varchar(60)
);
insert into t_mergeinto_07_02
values (1502, 'olympus camera', 'electrncs');
insert into t_mergeinto_07_02
values (1601, 'lamaze', 'toys');
insert into t_mergeinto_07_02
values (1666, 'harry potter', 'toys');
insert into t_mergeinto_07_02
values (1700, 'wait interface', 'books');
select *
from t_mergeinto_07_02
order by product_id;
--step2:进行merge into 操作; expect:成功
MERGE INTO t_mergeinto_07_01 AS t1
USING t_mergeinto_07_02 AS t2
ON t1.product_id = t2.product_id
WHEN MATCHED AND t1.product_name != 'play gym' THEN
    UPDATE
    SET t1.product_name = t2.product_name,
        t1.category     = t2.category
WHEN NOT MATCHED AND t2.category = 'books' THEN
    INSERT (product_id, product_name, category)
    VALUES (t2.product_id, t2.product_name, t2.category);

--step3: 查询更新后的结果; expect: 成功
select *
from t_mergeinto_07_01
order by product_id;
--step4: 清理环境删除表; expect: 成功
drop table t_mergeinto_07_01;
drop table t_mergeinto_07_02;