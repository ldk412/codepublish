-- @testpoint: 目标表和源表都不存在进行merge into操作,合理报错
-- @owner: yuchen
--step1: 进行merge into 操作 expect: 失败
merge into t_mergeinto_09_01 as t1
    using t_mergeinto_09_02 as t2
    on t1.product_id = t2.product_id
when matched and t1.product_name != 'play gym' then
    update
    set t1.product_name = t2.product_name,
    t1.category = t2.category
when not matched and t2.category = 'books' then
    insert (product_id, product_name, category)
    values (t2.product_id, t2.product_name, t2.category)
