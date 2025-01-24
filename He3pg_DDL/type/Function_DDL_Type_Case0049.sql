-- @owner: zhangshuai3
-- @testpoint: 创建并使用自定义类型创建视图，重命名自定义类型后获取视图定义

--step1:创建类型;expect:成功
drop type if exists type0049 cascade;
create type type0049 as
(
    a int
);

--step2:创建视图;expect:成功
drop view if exists v_type_0049 cascade;
create view v_type_0049 as
select '(123)'::type0049 c;
select pg_get_viewdef('v_type_0049');

--step3:重命名类型名;expect:成功
alter type type0049 rename to type0049_new;

--step4:查看视图定义;expect:成功
select pg_get_viewdef('v_type_0049');

--step5:清理环境;expect:成功
drop view v_type_0049 cascade;
drop type type0049_new;