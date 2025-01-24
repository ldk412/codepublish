-- @owner: zhangshuai3
-- @testpoint: 通过prepare方式,为smallserial类型的字段里插入数据,合理报错

--step1:建表 expect:成功
drop table if exists t_ddl_type_0046;
create table t_ddl_type_0046
(
    id int,
    c1 smallserial
);

--step2:创建prepare语句 expect:合理报错
prepare myinsert(int, smallserial) as insert into t_ddl_type_0046
    values ($1, $2);

--step3:清理环境 expect:成功
drop table if exists t_ddl_type_0046;