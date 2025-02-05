

-- @testpoint: local temp table 不支持serial column,合理报错
-- @owner: jikang

--step1:创建local temp表,使用serial列 expect:合理报错
drop table if exists t_local_temp_0324_01;
create temporary table t_local_temp_0324_01(id serial not null,
        name varchar(50),
        foo integer,
        primary key (id),
        constraint t_local_temp_un_0324_01 unique(name));

--step2:创建global temp表,使用serial列 expect:成功
drop table if exists t_local_temp_0324_02;
create global temporary table t_local_temp_0324_02(id serial not null,
        name varchar(50),
        foo integer,
        primary key(id),
        constraint t_local_temp_un_0324_02 unique(name));

--step3:清理环境 expect:成功
drop table if exists t_local_temp_0324_01;
drop table if exists t_local_temp_0324_02;
