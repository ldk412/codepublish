-- @testpoint: 目标表不存在，源表存在进行merge into操作,合理报错
-- @owner: yuchen
--step1:创建源表并插入数据; expect:成功
drop table if exists t_mergeinto_08_01;
create table t_mergeinto_08_01
(
    product_id   integer,
    product_name varchar(60),
    category     varchar(60)
);
insert into t_mergeinto_08_01
values (1502, 'olympus camera', 'electrncs');
insert into t_mergeinto_08_01
values (1601, 'lamaze', 'toys');
insert into t_mergeinto_08_01
values (1666, 'harry potter', 'toys');
insert into t_mergeinto_08_01
values (1700, 'wait interface', 'books');

merge into t_mergeinto_08_02 as t2
using t_mergeinto_08_01 as t1
on t2.product_id = t1.product_id
when matched and t2.product_name != 'play gym' then
    update
    set t2.product_name = t1.product_name,
        t2.category     = t1.category
when not matched and t1.category = 'books' then
    insert (product_id, product_name, category)
    values (t1.product_id, t1.product_name, t1.category);
select *
from t_mergeinto_08_01
order by product_id;


--step3:清理环境删除表; expect:成功
drop table t_mergeinto_08_01;
