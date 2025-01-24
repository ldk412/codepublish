-- @owner: zhangshuai3
-- @testpoint: view视图更新默认值

--step1:建表插入数据;expect:成功
drop table if exists test cascade;
create table test
(
    pid integer default 10
);
insert into test
values (100);
--step2:创建视图，更新默认值;expect:成功
create or replace view v_test as
select *
from test;
update v_test
set pid = DEFAULT;
--step3:查询表数据、视图;expect:成功
select *
from test;
select *
from v_test;
--step4:更新表中pid默认值;expect:成功
ALTER TABLE test
    ALTER COLUMN pid SET DEFAULT 5000;
--step5:视图更新默认值;expect:成功
update v_test
set pid = DEFAULT;
--step6:查询表数据、视图;expect:成功
select *
from test;
select *
from v_test;