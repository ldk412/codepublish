-- @owner: zhangshuai3
-- @testpoint: 对视图进行dml操作

--step1:建表;expect:成功
drop table if exists table_view_003;
create table table_view_003
(
    id   int,
    name varchar(20)
);
--step2:插入数据;expect:成功
insert into table_view_003
values (1, 'hello'),
       (2, 'world');
insert into table_view_003
values (2344, '数据库'),
       (2, '测试');
--step3:查询;expect:成功
select *
from table_view_003;
--step4:创建视图;expect:成功
create or replace view temp_view_003 as
select *
from table_view_003;
--step5:给视图插入数据;expect:成功
insert into temp_view_003
values (123, 'hello');
--step6:修改视图数据;expect:成功
update temp_view_003
set id = id + 2
where name = 'hello';
--step7:清理环境;expect:成功
delete
from temp_view_003;
drop table table_view_003 cascade;